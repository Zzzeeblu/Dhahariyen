<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Services\OrderService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;

class OrderController extends Controller
{
    public function __construct(private readonly OrderService $orderService) {}

    public function index(Request $request): JsonResponse
    {
        Gate::authorize('viewAny', Order::class);

        $user = $request->user();
        $isDapur = $user->hasRole('dapur');

        $relations = ['items.menu', 'items.varian', 'meja', 'payments'];
        if (! $isDapur) {
            $relations[] = 'pelanggan';
            $relations[] = 'delivery.kurir:user_id,nama,username,role,no_hp,is_active';
            $relations[] = 'kasir:user_id,nama';
        }

        $query = Order::query()->with($relations);

        if ($isDapur) {
            $query->whereIn('order_status', ['accepted', 'preparing', 'ready'])
                ->orderBy('waktu_pesan');
        } else {
            if ($request->filled('status')) {
                $statuses = array_filter(explode(',', (string) $request->string('status')));
                $query->whereIn('order_status', $statuses);
            }
            if ($request->filled('channel')) {
                $query->where('order_channel', $request->string('channel'));
            }
            if ($request->filled('tanggal')) {
                $query->whereDate('waktu_pesan', $request->string('tanggal'));
            }
            $query->orderByDesc('waktu_pesan');
        }

        if ($request->filled('since')) {
            $query->where('waktu_pesan', '>=', $request->date('since'));
        }

        $orders = $query->get();

        if (! $user->hasRole('owner')) {
            $orders->each(function (Order $order) {
                $order->items->makeHidden(['hpp_satuan']);
                $order->items->each(fn ($item) => $item->menu?->makeHidden(['hpp_estimasi']));
            });
        }

        return response()->json([
            'data' => $orders,
            'server_time' => now()->toIso8601String(),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        Gate::authorize('create', Order::class);

        $warungId = $request->user()->warung_id;
        $data = $request->validate([
            'client_order_uuid' => ['required', 'string', 'max:64'],
            'external_order_ref' => ['nullable', 'string', 'max:100'],
            'order_channel' => ['required', Rule::in(['qr_meja', 'kasir_pos', 'whatsapp', 'telepon', 'gofood', 'grabfood', 'shopeefood'])],
            'fulfillment_method' => ['required', Rule::in(['dine_in', 'takeaway', 'self_delivery', 'platform_delivery'])],
            'meja_id' => ['nullable', 'integer', Rule::exists('meja', 'meja_id')->where('warung_id', $warungId)],
            'pelanggan_id' => ['nullable', 'integer', Rule::exists('pelanggan', 'pelanggan_id')->where('warung_id', $warungId)],
            'nama_pelanggan' => ['nullable', 'string', 'max:150'],
            'no_telepon' => ['nullable', 'string', 'max:30'],
            'diskon_amount' => ['nullable', 'numeric', 'min:0'],
            'platform_fee' => ['nullable', 'numeric', 'min:0'],
            'catatan_umum' => ['nullable', 'string', 'max:1000'],
            'metode_pembayaran' => ['nullable', Rule::in(['tunai', 'qris', 'transfer', 'saldo_platform'])],
            'alamat_pengantaran' => ['required_if:fulfillment_method,self_delivery', 'nullable', 'string', 'max:500'],
            'no_hp_penerima' => ['required_if:fulfillment_method,self_delivery', 'nullable', 'string', 'max:30'],
            'biaya_antar' => ['nullable', 'numeric', 'min:0'],
            'catatan_pengantaran' => ['nullable', 'string', 'max:500'],
            'items' => ['required', 'array', 'min:1'],
            'items.*.menu_id' => ['required', 'integer', Rule::exists('menu_items', 'menu_id')->where('warung_id', $warungId)],
            'items.*.varian_id' => ['nullable', 'integer', 'exists:menu_varian,varian_id'],
            'items.*.qty' => ['required', 'integer', 'min:1', 'max:100'],
            'items.*.catatan_item' => ['nullable', 'string', 'max:300'],
        ]);

        // Validasi unik external_order_ref per channel
        if (! empty($data['external_order_ref'])) {
            $dupRef = Order::query()
                ->where('order_channel', $data['order_channel'])
                ->where('external_order_ref', $data['external_order_ref'])
                ->where('client_order_uuid', '!=', $data['client_order_uuid'])
                ->exists();
            if ($dupRef) {
                return response()->json([
                    'message' => 'Nomor referensi pesanan kanal ini sudah tercatat.',
                    'errors' => ['external_order_ref' => ['Duplikat external_order_ref pada kanal yang sama.']],
                ], 422);
            }
        }

        $result = $this->orderService->createOrder($data, $request->user()->user_id, false);
        $order = $result['order'];

        if (! $request->user()->hasRole('owner')) {
            $order->items->makeHidden(['hpp_satuan']);
            $order->items->each(fn ($item) => $item->menu?->makeHidden(['hpp_estimasi']));
        }

        return response()->json([
            'data' => $order,
            'idempotent_replayed' => ! $result['created'],
        ], $result['created'] ? 201 : 200);
    }

    public function show(Request $request, Order $order): JsonResponse
    {
        Gate::authorize('view', $order);

        $user = $request->user();
        $relations = ['items.menu', 'items.varian', 'meja', 'payments.verifiedBy:user_id,nama', 'kasir:user_id,nama'];
        if ($user->hasRole('owner', 'kasir')) {
            $relations[] = 'pelanggan';
            $relations[] = 'delivery.kurir:user_id,nama,username,role,no_hp,is_active';
        } elseif ($user->hasRole('kurir')) {
            $relations[] = 'delivery';
        }

        $order->load($relations);

        if (! $user->hasRole('owner')) {
            $order->items->makeHidden(['hpp_satuan']);
            $order->items->each(fn ($item) => $item->menu?->makeHidden(['hpp_estimasi']));
        }

        return response()->json(['data' => $order]);
    }

    public function transisi(Request $request, Order $order): JsonResponse
    {
        Gate::authorize('transition', $order);

        $data = $request->validate([
            'order_status' => ['required', Rule::in(['accepted', 'preparing', 'ready', 'completed'])],
        ]);

        $nextStatus = $data['order_status'];

        // Dapur hanya boleh mengubah accepted -> preparing dan preparing -> ready
        if ($request->user()->hasRole('dapur') && ! in_array($nextStatus, ['preparing', 'ready'], true)) {
            return response()->json([
                'message' => 'Role dapur hanya dapat mengubah status ke preparing atau ready.',
                'errors' => ['order_status' => ['Aksi tidak diizinkan untuk dapur.']],
            ], 403);
        }

        if (! $order->canTransitionTo($nextStatus)) {
            return response()->json([
                'message' => "Transisi status dari '{$order->order_status}' ke '{$nextStatus}' tidak sah.",
                'errors' => ['order_status' => ['Transisi status pesanan tidak valid.']],
            ], 422);
        }

        $updates = ['order_status' => $nextStatus];
        if ($nextStatus === 'ready') {
            $updates['waktu_selesai_dapur'] = now();
        }
        if ($nextStatus === 'accepted' && ! $order->kasir_user_id && $request->user()->hasRole('owner', 'kasir')) {
            $updates['kasir_user_id'] = $request->user()->user_id;
        }

        $order->update($updates);

        if ($nextStatus === 'completed') {
            $this->orderService->releaseMejaIfIdle($order);
        }

        return response()->json([
            'data' => $order->fresh(['items.menu', 'items.varian', 'payments', 'delivery', 'meja']),
        ]);
    }

    public function cancel(Request $request, Order $order): JsonResponse
    {
        Gate::authorize('cancel', $order);

        $data = $request->validate([
            'alasan' => ['required', 'string', 'min:3', 'max:500'],
        ]);

        if (! $order->canTransitionTo('cancelled')) {
            return response()->json([
                'message' => "Pesanan berstatus '{$order->order_status}' tidak dapat dibatalkan.",
                'errors' => ['order_status' => ['Pembatalan hanya diizinkan dari pending, accepted, atau preparing.']],
            ], 422);
        }

        $catatan = trim(($order->catatan_umum ? $order->catatan_umum.' | ' : '').'Alasan batal: '.$data['alasan']);

        $order->update([
            'order_status' => 'cancelled',
            'catatan_umum' => $catatan,
        ]);

        $this->orderService->releaseMejaIfIdle($order);

        return response()->json([
            'data' => $order->fresh(['items.menu', 'payments', 'delivery', 'meja']),
        ]);
    }
}
