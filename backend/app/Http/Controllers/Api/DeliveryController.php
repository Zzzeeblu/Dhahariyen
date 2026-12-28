<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Delivery;
use App\Models\Order;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;

class DeliveryController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        Gate::authorize('viewAny', Delivery::class);

        $user = $request->user();
        $query = Delivery::query()
            ->with(['order.items.menu', 'order.pelanggan', 'kurir:user_id,nama,username,role,no_hp,is_active'])
            ->orderByDesc('delivery_id');

        if ($user->hasRole('kurir')) {
            $query->where('kurir_user_id', $user->user_id);
        }

        if ($request->filled('status')) {
            $query->where('delivery_status', $request->string('status'));
        }

        $deliveries = $query->get();

        if (! $user->hasRole('owner')) {
            $deliveries->each(function (Delivery $d) {
                $d->order?->items->makeHidden(['hpp_satuan']);
                $d->order?->items->each(fn ($item) => $item->menu?->makeHidden(['hpp_estimasi']));
            });
        }

        return response()->json(['data' => $deliveries]);
    }

    public function upsertForOrder(Request $request, Order $order): JsonResponse
    {
        Gate::authorize('manage', Delivery::class);

        $data = $request->validate([
            'alamat_pengantaran' => ['required', 'string', 'max:500'],
            'no_hp_penerima' => ['required', 'string', 'max:30'],
            'biaya_antar' => ['required', 'numeric', 'min:0'],
            'catatan_pengantaran' => ['nullable', 'string', 'max:500'],
        ]);

        $delivery = Delivery::query()->updateOrCreate(
            ['order_id' => $order->order_id],
            [
                'alamat_pengantaran' => $data['alamat_pengantaran'],
                'no_hp_penerima' => $data['no_hp_penerima'],
                'biaya_antar' => round((float) $data['biaya_antar'], 2),
                'catatan_pengantaran' => $data['catatan_pengantaran'] ?? null,
            ]
        );

        return response()->json(['data' => $delivery->fresh(['order', 'kurir:user_id,nama,username,role,no_hp,is_active'])]);
    }

    public function assign(Request $request, Delivery $delivery): JsonResponse
    {
        Gate::authorize('manage', Delivery::class);

        $data = $request->validate([
            'kurir_user_id' => ['nullable', 'integer', 'exists:users,user_id'],
            'nama_kurir_eksternal' => ['nullable', 'string', 'max:120'],
        ]);

        if (empty($data['kurir_user_id']) && empty($data['nama_kurir_eksternal'])) {
            return response()->json([
                'message' => 'Pilih kurir internal atau isi nama kurir eksternal.',
                'errors' => ['kurir' => ['Minimal salah satu kurir harus diisi.']],
            ], 422);
        }

        if (! empty($data['kurir_user_id'])) {
            $kurir = User::query()
                ->where('warung_id', $request->user()->warung_id)
                ->find($data['kurir_user_id']);
            if (! $kurir || ! $kurir->hasRole('kurir', 'owner', 'kasir') || ! $kurir->is_active) {
                return response()->json([
                    'message' => 'Kurir internal tidak valid atau nonaktif.',
                    'errors' => ['kurir_user_id' => ['Akun kurir tidak aktif atau tidak valid.']],
                ], 422);
            }
        }

        $delivery->update([
            'kurir_user_id' => $data['kurir_user_id'] ?? null,
            'nama_kurir_eksternal' => $data['nama_kurir_eksternal'] ?? null,
            'delivery_status' => 'assigned',
            'waktu_ditugaskan' => now(),
        ]);

        return response()->json(['data' => $delivery->fresh(['order', 'kurir:user_id,nama,username,role,no_hp,is_active'])]);
    }

    public function updateStatus(Request $request, Delivery $delivery): JsonResponse
    {
        Gate::authorize('updateStatus', $delivery);

        $data = $request->validate([
            'delivery_status' => ['required', Rule::in(['waiting_courier', 'assigned', 'picked_up', 'on_the_way', 'delivered', 'failed'])],
            'catatan_pengantaran' => ['nullable', 'string', 'max:500'],
        ]);

        $updates = [
            'delivery_status' => $data['delivery_status'],
        ];
        if (array_key_exists('catatan_pengantaran', $data)) {
            $updates['catatan_pengantaran'] = $data['catatan_pengantaran'];
        }
        if ($data['delivery_status'] === 'delivered') {
            $updates['waktu_terkirim'] = now();
        }

        $delivery->update($updates);

        return response()->json(['data' => $delivery->fresh(['order', 'kurir:user_id,nama,username,role,no_hp,is_active'])]);
    }
}
