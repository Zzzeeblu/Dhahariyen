<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\JamOperasional;
use App\Models\KategoriMenu;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\Order;
use App\Models\WarungSetting;
use App\Services\OrderService;
use App\Support\DeliveryQr;
use App\Support\ImageDataUri;
use App\Support\WarungContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class PublicOrderController extends Controller
{
    public function __construct(private readonly OrderService $orderService) {}

    public function meja(string $kodeQr): JsonResponse
    {
        $deliveryWarungId = DeliveryQr::parseWarungId($kodeQr);
        if ($deliveryWarungId !== null) {
            $warung = WarungSetting::query()->find($deliveryWarungId);
            if (! $warung) {
                return response()->json([
                    'message' => 'Kode QR pengantaran tidak valid.',
                    'errors' => ['kode_qr' => ['Warung tidak ditemukan.']],
                ], 404);
            }
            if (! $warung->menerima_antar) {
                return response()->json([
                    'message' => 'Layanan pesan antar sedang tidak aktif.',
                    'errors' => ['meja' => ['Warung tidak menerima pesanan antar saat ini.']],
                ], 422);
            }
            $meja = DeliveryQr::virtualMeja($warung->id);
            $isDeliveryQr = true;
        } else {
            $meja = Meja::withoutGlobalScope('warung')->where('kode_qr', $kodeQr)->first();
            if (! $meja) {
                return response()->json([
                    'message' => 'Kode QR meja tidak valid.',
                    'errors' => ['kode_qr' => ['Meja tidak ditemukan.']],
                ], 404);
            }

            if ($meja->status_meja === 'nonaktif') {
                return response()->json([
                    'message' => 'Meja ini sedang tidak aktif.',
                    'errors' => ['meja' => ['Status meja nonaktif.']],
                ], 422);
            }
            $isDeliveryQr = false;
        }

        return WarungContext::runWith($meja->warung_id, function () use ($meja, $isDeliveryQr): JsonResponse {
            $warung = WarungSetting::current();
            $jadwal = JamOperasional::query()->orderBy('hari')->get();
            $todayIso = (int) now()->dayOfWeekIso;
            $todaySchedule = $jadwal->firstWhere('hari', $todayIso);
            $isOpenEffective = (bool) ($warung?->is_open && ! ($todaySchedule?->is_libur ?? false));

            $kategoris = KategoriMenu::query()->orderBy('kategori_id')->get();
            $menus = MenuItem::query()
                ->with(['kategori', 'varians' => fn ($q) => $q->orderBy('varian_id')])
                ->orderBy('menu_id')
                ->get()
                ->makeHidden(['hpp_estimasi']);

            return response()->json([
                'data' => [
                    'is_delivery_qr' => $isDeliveryQr,
                    'warung' => $warung ? [
                        'nama_warung' => $warung->nama_warung,
                        'alamat' => $warung->alamat,
                        'no_hp' => $warung->no_hp,
                        'is_open' => $isOpenEffective,
                        'qris_image_url' => $warung->qris_image_url,
                        'menerima_antar' => $warung->menerima_antar,
                        'biaya_antar_flat' => $warung->biaya_antar_flat,
                    ] : null,
                    'meja' => $meja,
                    'jam_operasional' => $jadwal,
                    'kategori' => $kategoris,
                    'menu' => $menus,
                ],
            ]);
        });
    }

    public function storeOrder(Request $request): JsonResponse
    {
        $data = $request->validate([
            'kode_qr' => ['required', 'string', 'max:64'],
            'client_order_uuid' => ['required', 'string', 'max:64'],
            'fulfillment_method' => ['required', Rule::in(['dine_in', 'takeaway', 'self_delivery'])],
            'metode_pembayaran' => ['required', Rule::in(['qris', 'tunai'])],
            'nama_pelanggan' => ['required', 'string', 'max:150'],
            'no_telepon' => ['nullable', 'string', 'max:30'],
            'catatan_umum' => ['nullable', 'string', 'max:500'],
            'alamat_pengantaran' => ['required_if:fulfillment_method,self_delivery', 'nullable', 'string', 'max:500'],
            'no_hp_penerima' => ['required_if:fulfillment_method,self_delivery', 'nullable', 'string', 'max:30'],
            'catatan_pengantaran' => ['nullable', 'string', 'max:500'],
            'items' => ['required', 'array', 'min:1'],
            'items.*.menu_id' => ['required', 'integer', 'exists:menu_items,menu_id'],
            'items.*.varian_id' => ['nullable', 'integer', 'exists:menu_varian,varian_id'],
            'items.*.qty' => ['required', 'integer', 'min:1', 'max:50'],
            'items.*.catatan_item' => ['nullable', 'string', 'max:250'],
            'items.*.expected_harga_satuan' => ['nullable', 'numeric', 'min:0'],
        ]);

        $deliveryWarungId = DeliveryQr::parseWarungId($data['kode_qr']);
        if ($deliveryWarungId !== null) {
            if (! WarungSetting::query()->whereKey($deliveryWarungId)->exists()) {
                return response()->json([
                    'message' => 'Kode QR pengantaran tidak valid.',
                    'errors' => ['kode_qr' => ['Warung tidak ditemukan.']],
                ], 404);
            }
            if ($data['fulfillment_method'] !== 'self_delivery') {
                return response()->json([
                    'message' => 'QR Pengantaran hanya untuk pesanan antar.',
                    'errors' => ['fulfillment_method' => ['Gunakan layanan pesan antar pada QR Pengantaran.']],
                ], 422);
            }
            $warungId = $deliveryWarungId;
            $mejaId = null;
        } else {
            $meja = Meja::withoutGlobalScope('warung')->where('kode_qr', $data['kode_qr'])->first();
            if (! $meja) {
                return response()->json([
                    'message' => 'Kode QR meja tidak valid.',
                    'errors' => ['kode_qr' => ['Meja tidak ditemukan.']],
                ], 404);
            }

            if ($meja->status_meja === 'nonaktif') {
                return response()->json([
                    'message' => 'Meja ini sedang tidak aktif.',
                    'errors' => ['kode_qr' => ['Meja nonaktif.']],
                ], 422);
            }
            $warungId = $meja->warung_id;
            $mejaId = $meja->meja_id;
        }

        return WarungContext::runWith($warungId, function () use ($data, $mejaId): JsonResponse {
            $warung = WarungSetting::current();
            $todaySchedule = JamOperasional::query()->where('hari', (int) now()->dayOfWeekIso)->first();
            if (! $warung || ! $warung->is_open || ($todaySchedule && $todaySchedule->is_libur)) {
                return response()->json([
                    'message' => 'Warung sedang tutup. Pesanan belum dapat diproses.',
                    'errors' => ['warung' => ['Warung sedang tutup.']],
                ], 422);
            }

            if ($data['fulfillment_method'] === 'self_delivery' && ! $warung->menerima_antar) {
                return response()->json([
                    'message' => 'Layanan pesan antar sedang tidak tersedia.',
                    'errors' => ['fulfillment_method' => ['Warung tidak menerima pengantaran saat ini.']],
                ], 422);
            }

            $payload = array_merge($data, [
                'order_channel' => 'qr_meja',
                'meja_id' => $mejaId,
            ]);

            $result = $this->orderService->createOrder($payload, null, true);
            $order = $result['order'];

            return response()->json([
                'data' => $this->serializePublicOrder($order, true),
                'idempotent_replayed' => ! $result['created'],
            ], $result['created'] ? 201 : 200);
        });
    }

    public function showOrder(Request $request, string $nomor): JsonResponse
    {
        $order = $this->resolveAuthorizedPublicOrder($request, $nomor);
        if ($order instanceof JsonResponse) {
            return $order;
        }

        return WarungContext::runWith($order->warung_id, fn (): JsonResponse => response()->json([
            'data' => $this->serializePublicOrder($order, false),
        ]));
    }

    public function klaimBayar(Request $request, string $nomor): JsonResponse
    {
        $order = $this->resolveAuthorizedPublicOrder($request, $nomor);
        if ($order instanceof JsonResponse) {
            return $order;
        }

        $request->validate([
            'bukti_pembayaran' => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:2048'],
            'bukti_pembayaran_data_url' => ['nullable', 'string', 'max:900000'],
        ]);

        $buktiUrl = ImageDataUri::fromRequest($request, 'bukti_pembayaran', 'bukti_pembayaran_data_url');

        return WarungContext::runWith($order->warung_id, function () use ($order, $buktiUrl): JsonResponse {
            $payment = $order->payments()->latest('payment_id')->first();
            if (! $payment) {
                return response()->json([
                    'message' => 'Data pembayaran tidak ditemukan.',
                    'errors' => ['payment' => ['Pesanan belum memiliki tagihan pembayaran.']],
                ], 404);
            }

            if ($payment->status_pembayaran === 'paid') {
                return response()->json([
                    'message' => 'Pembayaran sudah diverifikasi lunas oleh kasir.',
                    'data' => [
                        'payment_id' => $payment->payment_id,
                        'status_pembayaran' => $payment->status_pembayaran,
                        'klaim_bayar_at' => $payment->klaim_bayar_at?->toIso8601String(),
                        'waktu_bayar' => $payment->waktu_bayar?->toIso8601String(),
                        'bukti_pembayaran_url' => $payment->bukti_pembayaran_url,
                    ],
                ]);
            }

            // Bukti pembayaran wajib diunggah sebelum konfirmasi klaim bayar
            $finalBukti = $buktiUrl ?? $payment->bukti_pembayaran_url;
            if (empty($finalBukti)) {
                return response()->json([
                    'message' => 'Bukti pembayaran wajib diunggah sebelum konfirmasi.',
                    'errors' => ['bukti_pembayaran' => ['Unggah foto bukti pembayaran terlebih dahulu.']],
                ], 422);
            }

            // Penting: klaim bayar HANYA mengisi klaim_bayar_at & bukti; status tetap unpaid sampai kasir verify!
            $payment->update([
                'klaim_bayar_at' => $payment->klaim_bayar_at ?? now(),
                'bukti_pembayaran_url' => $finalBukti,
            ]);
            $fresh = $payment->fresh();

            return response()->json([
                'message' => 'Klaim pembayaran diterima. Menunggu verifikasi kasir.',
                'data' => [
                    'payment_id' => $fresh->payment_id,
                    'status_pembayaran' => $fresh->status_pembayaran,
                    'klaim_bayar_at' => $fresh->klaim_bayar_at?->toIso8601String(),
                    'bukti_pembayaran_url' => $fresh->bukti_pembayaran_url,
                ],
            ]);
        });
    }

    public function nota(Request $request, string $nomor): JsonResponse
    {
        $order = $this->resolveAuthorizedPublicOrder($request, $nomor);
        if ($order instanceof JsonResponse) {
            return $order;
        }

        return WarungContext::runWith($order->warung_id, function () use ($order): JsonResponse {
            $order->load(['items.menu', 'items.varian', 'payments.verifiedBy:user_id,nama', 'delivery', 'meja', 'kasir:user_id,nama']);
            $warung = WarungSetting::current();
            $payment = $order->payments->last();
            $biayaAntar = (float) ($order->delivery?->biaya_antar ?? 0);
            $total = round(($order->gross_amount - $order->diskon_amount) + $biayaAntar, 2);

            return response()->json([
                'data' => [
                    'nomor_order' => $order->nomor_order,
                    'order_status' => $order->order_status,
                    'fulfillment_method' => $order->fulfillment_method,
                    'meja' => $order->meja?->nomor_meja,
                    'waktu_pesan' => $order->waktu_pesan?->toIso8601String(),
                    'waktu_bayar' => $payment?->waktu_bayar?->toIso8601String(),
                    'metode_pembayaran' => $payment?->metode_pembayaran,
                    'status_pembayaran' => $payment?->status_pembayaran ?? 'unpaid',
                    'kasir' => $payment?->verifiedBy?->nama ?? $order->kasir?->nama ?? 'Kasir Warung',
                    'warung' => $warung ? [
                        'nama_warung' => $warung->nama_warung,
                        'alamat' => $warung->alamat,
                        'no_hp' => $warung->no_hp,
                    ] : null,
                    'items' => $order->items->map(fn ($i) => [
                        'nama_menu' => $i->menu?->nama_menu,
                        'nama_varian' => $i->varian?->nama_varian,
                        'qty' => $i->qty,
                        'harga_satuan' => $i->harga_satuan,
                        'subtotal' => $i->subtotal,
                        'catatan_item' => $i->catatan_item,
                    ])->values(),
                    'gross_amount' => $order->gross_amount,
                    'diskon_amount' => $order->diskon_amount,
                    'biaya_antar' => $biayaAntar,
                    'total_bayar' => $total,
                ],
            ]);
        });
    }

    private function resolveAuthorizedPublicOrder(Request $request, string $nomor): Order|JsonResponse
    {
        $token = (string) ($request->query('token') ?? $request->input('token', ''));
        if ($token === '') {
            return response()->json([
                'message' => 'Token akses pesanan wajib disertakan.',
                'errors' => ['token' => ['Parameter token diperlukan.']],
            ], 403);
        }

        $order = Order::withoutGlobalScope('warung')
            ->where('nomor_order', $nomor)
            ->first();

        if (! $order) {
            return response()->json([
                'message' => 'Pesanan tidak ditemukan.',
                'errors' => ['nomor_order' => ['Pesanan tidak ditemukan.']],
            ], 404);
        }

        if (! hash_equals($order->public_token, $token)) {
            return response()->json([
                'message' => 'Token akses pesanan tidak valid.',
                'errors' => ['token' => ['Akses ditolak.']],
            ], 403);
        }

        WarungContext::runWith($order->warung_id, fn () => $order->load(['items.menu', 'items.varian', 'payments', 'delivery', 'meja']));

        return $order;
    }

    private function serializePublicOrder(Order $order, bool $includeToken): array
    {
        $payment = $order->payments->last();
        $biayaAntar = (float) ($order->delivery?->biaya_antar ?? 0);

        $data = [
            'order_id' => $order->order_id,
            'nomor_order' => $order->nomor_order,
            'order_status' => $order->order_status,
            'fulfillment_method' => $order->fulfillment_method,
            'meja' => $order->meja ? [
                'nomor_meja' => $order->meja->nomor_meja,
                'kode_qr' => $order->meja->kode_qr,
            ] : null,
            'waktu_pesan' => $order->waktu_pesan?->toIso8601String(),
            'waktu_selesai_dapur' => $order->waktu_selesai_dapur?->toIso8601String(),
            'gross_amount' => $order->gross_amount,
            'diskon_amount' => $order->diskon_amount,
            'biaya_antar' => $biayaAntar,
            'total_bayar' => round(($order->gross_amount - $order->diskon_amount) + $biayaAntar, 2),
            'catatan_umum' => $order->catatan_umum,
            'estimasi_menit' => $this->estimateKitchenMinutes(),
            'items' => $order->items->map(fn ($i) => [
                'order_item_id' => $i->order_item_id,
                'menu_id' => $i->menu_id,
                'nama_menu' => $i->menu?->nama_menu,
                'varian_id' => $i->varian_id,
                'nama_varian' => $i->varian?->nama_varian,
                'qty' => $i->qty,
                'harga_satuan' => $i->harga_satuan,
                'subtotal' => $i->subtotal,
                'catatan_item' => $i->catatan_item,
            ])->values(),
            'payment' => $payment ? [
                'payment_id' => $payment->payment_id,
                'metode_pembayaran' => $payment->metode_pembayaran,
                'jumlah_tagihan' => $payment->jumlah_tagihan,
                'status_pembayaran' => $payment->status_pembayaran,
                'klaim_bayar_at' => $payment->klaim_bayar_at?->toIso8601String(),
                'waktu_bayar' => $payment->waktu_bayar?->toIso8601String(),
                'bukti_pembayaran_url' => $payment->bukti_pembayaran_url,
            ] : null,
            'delivery' => $order->delivery ? [
                'delivery_status' => $order->delivery->delivery_status,
                'biaya_antar' => $order->delivery->biaya_antar,
                'waktu_ditugaskan' => $order->delivery->waktu_ditugaskan?->toIso8601String(),
                'waktu_terkirim' => $order->delivery->waktu_terkirim?->toIso8601String(),
            ] : null,
        ];

        if ($includeToken) {
            $data['public_token'] = $order->public_token;
        }

        return $data;
    }

    private function estimateKitchenMinutes(): array
    {
        $completedRecent = Order::query()
            ->whereNotNull('waktu_selesai_dapur')
            ->where('waktu_pesan', '>=', now()->subDays(7))
            ->get(['waktu_pesan', 'waktu_selesai_dapur']);

        if ($completedRecent->isEmpty()) {
            return ['min' => 10, 'max' => 15, 'is_fallback' => true];
        }

        $avg = (int) round($completedRecent->avg(
            fn (Order $o) => max(1, $o->waktu_pesan->diffInMinutes($o->waktu_selesai_dapur))
        ));

        return [
            'min' => max(5, $avg - 2),
            'max' => max(8, $avg + 3),
            'is_fallback' => false,
        ];
    }
}
