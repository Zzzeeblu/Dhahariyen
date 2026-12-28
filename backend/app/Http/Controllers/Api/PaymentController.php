<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\KasirShift;
use App\Models\Order;
use App\Models\Payment;
use App\Services\OrderService;
use App\Support\ImageDataUri;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;

class PaymentController extends Controller
{
    public function __construct(private readonly OrderService $orderService) {}

    public function store(Request $request, Order $order): JsonResponse
    {
        Gate::authorize('create', Payment::class);

        if ($order->order_status === 'cancelled') {
            return response()->json([
                'message' => 'Tidak dapat memproses pembayaran untuk pesanan yang dibatalkan.',
                'errors' => ['order' => ['Pesanan sudah dibatalkan.']],
            ], 422);
        }

        $data = $request->validate([
            'metode_pembayaran' => ['required', Rule::in(['tunai', 'qris', 'transfer', 'saldo_platform'])],
            'uang_diterima' => ['required_if:metode_pembayaran,tunai', 'nullable', 'numeric', 'min:0'],
            'referensi_pembayaran' => ['nullable', 'string', 'max:120'],
            'mark_paid' => ['sometimes', 'boolean'],
            'bukti_pembayaran' => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:2048'],
            'bukti_pembayaran_data_url' => ['nullable', 'string', 'max:900000'],
        ]);

        $buktiUrl = ImageDataUri::fromRequest($request, 'bukti_pembayaran', 'bukti_pembayaran_data_url');

        $tagihan = $this->orderService->calculateTotalTagihan($order);
        $user = $request->user();
        $metode = $data['metode_pembayaran'];

        $shiftId = null;
        $uangDiterima = null;
        $uangKembalian = null;
        $status = 'paid';
        $verifiedBy = $user->user_id;
        $waktuBayar = now();

        if ($metode === 'tunai') {
            $openShift = KasirShift::query()
                ->where('user_id', $user->user_id)
                ->where('status_shift', 'open')
                ->latest('shift_id')
                ->first();

            if (! $openShift) {
                return response()->json([
                    'message' => 'Buka shift kasir terlebih dahulu sebelum menerima pembayaran tunai.',
                    'errors' => ['shift' => ['Tidak ada shift kasir yang sedang dibuka.']],
                ], 422);
            }

            $uangDiterima = round((float) $data['uang_diterima'], 2);
            if ($uangDiterima < $tagihan) {
                return response()->json([
                    'message' => 'Uang diterima kurang dari jumlah tagihan.',
                    'errors' => ['uang_diterima' => ['Minimal sebesar Rp '.number_format($tagihan, 0, ',', '.').'.']],
                ], 422);
            }

            $uangKembalian = round($uangDiterima - $tagihan, 2);
            $shiftId = $openShift->shift_id;
        } elseif ($metode === 'saldo_platform') {
            $status = 'settled';
        } else {
            $markPaid = $request->boolean('mark_paid', true);
            if (! $markPaid) {
                $status = 'unpaid';
                $verifiedBy = null;
                $waktuBayar = null;
            }
        }

        // Perbarui payment unpaid yang sudah ada (mis. dari QR pelanggan) jika ada
        $existingUnpaid = $order->payments()->where('status_pembayaran', 'unpaid')->latest('payment_id')->first();
        $finalBukti = $buktiUrl ?? $existingUnpaid?->bukti_pembayaran_url;

        // Bukti pembayaran wajib untuk pelunasan non-tunai (QRIS & Transfer)
        if (in_array($metode, ['qris', 'transfer'], true) && $status === 'paid' && empty($finalBukti)) {
            return response()->json([
                'message' => 'Bukti pembayaran wajib diunggah sebelum memverifikasi pembayaran QRIS/Transfer.',
                'errors' => ['bukti_pembayaran' => ['Unggah foto bukti pembayaran terlebih dahulu.']],
            ], 422);
        }

        $attributes = [
            'shift_id' => $shiftId,
            'verified_by_user_id' => $verifiedBy,
            'metode_pembayaran' => $metode,
            'jumlah_tagihan' => $tagihan,
            'uang_diterima' => $uangDiterima,
            'uang_kembalian' => $uangKembalian,
            'referensi_pembayaran' => $data['referensi_pembayaran'] ?? $existingUnpaid?->referensi_pembayaran,
            'status_pembayaran' => $status,
            'waktu_bayar' => $waktuBayar,
            'bukti_pembayaran_url' => $finalBukti,
        ];

        if ($existingUnpaid) {
            $existingUnpaid->update($attributes);
            $payment = $existingUnpaid->fresh(['order', 'shift', 'verifiedBy:user_id,nama']);
        } else {
            $payment = Payment::query()->create(array_merge($attributes, ['order_id' => $order->order_id]))
                ->load(['order', 'shift', 'verifiedBy:user_id,nama']);
        }

        return response()->json(['data' => $payment], 201);
    }

    public function verify(Request $request, Payment $payment): JsonResponse
    {
        Gate::authorize('verify', $payment);

        if (in_array($payment->status_pembayaran, ['paid', 'settled'], true)) {
            return response()->json([
                'message' => 'Pembayaran ini sudah diverifikasi sebelumnya.',
                'errors' => ['payment' => ['Status pembayaran sudah lunas.']],
            ], 422);
        }

        $data = $request->validate([
            'referensi_pembayaran' => ['nullable', 'string', 'max:120'],
            'bukti_pembayaran' => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:2048'],
            'bukti_pembayaran_data_url' => ['nullable', 'string', 'max:900000'],
        ]);

        $buktiUrl = ImageDataUri::fromRequest($request, 'bukti_pembayaran', 'bukti_pembayaran_data_url');
        $finalBukti = $buktiUrl ?? $payment->bukti_pembayaran_url;

        if (empty($finalBukti)) {
            return response()->json([
                'message' => 'Bukti pembayaran wajib diunggah terlebih dahulu sebelum verifikasi pembayaran.',
                'errors' => ['bukti_pembayaran' => ['Belum ada bukti pembayaran yang diunggah.']],
            ], 422);
        }

        $payment->update([
            'status_pembayaran' => 'paid',
            'verified_by_user_id' => $request->user()->user_id,
            'waktu_bayar' => now(),
            'referensi_pembayaran' => $data['referensi_pembayaran'] ?? $payment->referensi_pembayaran,
            'bukti_pembayaran_url' => $finalBukti,
        ]);

        return response()->json([
            'data' => $payment->fresh(['order', 'verifiedBy:user_id,nama']),
        ]);
    }
}
