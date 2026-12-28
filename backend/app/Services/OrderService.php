<?php

namespace App\Services;

use App\Models\Delivery;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\MenuVarian;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Payment;
use App\Models\Pelanggan;
use App\Models\WarungSetting;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class OrderService
{
    public function __construct(private readonly HppCalculatorService $hppService) {}

    /**
     * @return array{order: Order, created: bool}
     */
    public function createOrder(array $payload, ?int $kasirUserId = null, bool $isPublic = false): array
    {
        // Idempotensi berdasarkan client_order_uuid
        $existing = Order::query()
            ->where('client_order_uuid', $payload['client_order_uuid'])
            ->with(['items.menu', 'items.varian', 'payments', 'delivery', 'meja', 'pelanggan'])
            ->first();

        if ($existing) {
            return ['order' => $existing, 'created' => false];
        }

        $order = DB::transaction(function () use ($payload, $kasirUserId, $isPublic) {
            $warung = WarungSetting::current();

            // Validasi & kalkulasi item di server (abaikan harga dari klien)
            $preparedItems = [];
            $grossAmount = 0.0;

            foreach ($payload['items'] as $idx => $rawItem) {
                $menu = MenuItem::query()->find($rawItem['menu_id']);
                if (! $menu || ! $menu->is_tersedia) {
                    throw ValidationException::withMessages([
                        "items.{$idx}.menu_id" => [
                            $menu
                                ? "Menu '{$menu->nama_menu}' sedang habis/tidak tersedia."
                                : 'Menu tidak ditemukan.',
                        ],
                    ]);
                }

                $varian = null;
                if (! empty($rawItem['varian_id'])) {
                    $varian = MenuVarian::query()
                        ->where('varian_id', $rawItem['varian_id'])
                        ->where('menu_id', $menu->menu_id)
                        ->first();

                    if (! $varian || ! $varian->is_tersedia) {
                        throw ValidationException::withMessages([
                            "items.{$idx}.varian_id" => ['Varian menu tidak valid atau sedang habis.'],
                        ]);
                    }
                }

                $hargaSatuan = round((float) $menu->harga_dasar + (float) ($varian?->tambahan_harga ?? 0), 2);

                // Deteksi perubahan harga jika klien mengirim expected_harga_satuan (web pelanggan)
                if (isset($rawItem['expected_harga_satuan']) && abs((float) $rawItem['expected_harga_satuan'] - $hargaSatuan) > 0.01) {
                    throw ValidationException::withMessages([
                        "items.{$idx}.expected_harga_satuan" => [
                            "Harga menu '{$menu->nama_menu}' berubah menjadi Rp ".number_format($hargaSatuan, 0, ',', '.').'.',
                        ],
                    ]);
                }

                $qty = (int) $rawItem['qty'];
                $subtotal = round($qty * $hargaSatuan, 2);
                $hppSatuan = $this->hppService->snapshotHppForOrderItem($menu, $varian?->varian_id);

                $grossAmount = round($grossAmount + $subtotal, 2);
                $preparedItems[] = [
                    'menu_id' => $menu->menu_id,
                    'varian_id' => $varian?->varian_id,
                    'qty' => $qty,
                    'harga_satuan' => $hargaSatuan,
                    'hpp_satuan' => $hppSatuan,
                    'subtotal' => $subtotal,
                    'catatan_item' => $rawItem['catatan_item'] ?? null,
                ];
            }

            $diskonAmount = $isPublic ? 0.0 : round((float) ($payload['diskon_amount'] ?? 0), 2);
            if ($diskonAmount > $grossAmount) {
                throw ValidationException::withMessages([
                    'diskon_amount' => ['Diskon tidak boleh melebihi total kotor pesanan.'],
                ]);
            }

            $platformFee = $isPublic ? 0.0 : round((float) ($payload['platform_fee'] ?? 0), 2);
            $payoutAmount = round(max(0, $grossAmount - $diskonAmount - $platformFee), 2);

            // Pelanggan (opsional, data sensitif terenkripsi via cast model)
            $pelangganId = $payload['pelanggan_id'] ?? null;
            if (! $pelangganId && ! empty($payload['nama_pelanggan'])) {
                $pelanggan = Pelanggan::query()->create([
                    'nama_pelanggan' => $payload['nama_pelanggan'],
                    'no_telepon' => $payload['no_telepon'] ?? null,
                    'alamat_utama' => $payload['alamat_pengantaran'] ?? null,
                ]);
                $pelangganId = $pelanggan->pelanggan_id;
            }

            $nomorOrder = $this->generateNextNomorOrder();

            $order = Order::query()->create([
                'nomor_order' => $nomorOrder,
                'client_order_uuid' => $payload['client_order_uuid'],
                'external_order_ref' => $payload['external_order_ref'] ?? null,
                'order_channel' => $payload['order_channel'],
                'fulfillment_method' => $payload['fulfillment_method'],
                'order_status' => 'pending',
                'meja_id' => $payload['meja_id'] ?? null,
                'pelanggan_id' => $pelangganId,
                'kasir_user_id' => $kasirUserId,
                'waktu_pesan' => now(),
                'gross_amount' => $grossAmount,
                'diskon_amount' => $diskonAmount,
                'platform_fee' => $platformFee,
                'payout_amount' => $payoutAmount,
                'catatan_umum' => $payload['catatan_umum'] ?? null,
                'public_token' => $this->generateUniquePublicToken(),
            ]);

            foreach ($preparedItems as $item) {
                OrderItem::query()->create(array_merge($item, ['order_id' => $order->order_id]));
            }

            // Tandai meja terisi jika dine_in
            if ($order->meja_id && $order->fulfillment_method === 'dine_in') {
                Meja::query()->where('meja_id', $order->meja_id)->update(['status_meja' => 'terisi']);
            }

            // Pengantaran mandiri (self_delivery)
            $biayaAntar = 0.0;
            if ($order->fulfillment_method === 'self_delivery') {
                $biayaAntar = $isPublic
                    ? (float) ($warung?->biaya_antar_flat ?? 0)
                    : (float) ($payload['biaya_antar'] ?? $warung?->biaya_antar_flat ?? 0);

                Delivery::query()->create([
                    'order_id' => $order->order_id,
                    'alamat_pengantaran' => $payload['alamat_pengantaran'],
                    'no_hp_penerima' => $payload['no_hp_penerima'],
                    'biaya_antar' => round($biayaAntar, 2),
                    'delivery_status' => 'waiting_courier',
                    'catatan_pengantaran' => $payload['catatan_pengantaran'] ?? null,
                ]);
            }

            // Buat catatan pembayaran awal jika metode dipilih saat checkout
            if (! empty($payload['metode_pembayaran'])) {
                $tagihan = round(($grossAmount - $diskonAmount) + $biayaAntar, 2);
                $isPlatformSettled = ! $isPublic && $payload['metode_pembayaran'] === 'saldo_platform';

                Payment::query()->create([
                    'order_id' => $order->order_id,
                    'verified_by_user_id' => $isPlatformSettled ? $kasirUserId : null,
                    'metode_pembayaran' => $payload['metode_pembayaran'],
                    'jumlah_tagihan' => $tagihan,
                    'status_pembayaran' => $isPlatformSettled ? 'settled' : 'unpaid',
                    'waktu_bayar' => $isPlatformSettled ? now() : null,
                ]);
            }

            return $order->load(['items.menu', 'items.varian', 'payments', 'delivery', 'meja', 'pelanggan']);
        });

        return ['order' => $order, 'created' => true];
    }

    public function releaseMejaIfIdle(Order $order): void
    {
        if (! $order->meja_id) {
            return;
        }

        $stillActive = Order::query()
            ->where('meja_id', $order->meja_id)
            ->where('order_id', '!=', $order->order_id)
            ->whereNotIn('order_status', ['completed', 'cancelled'])
            ->exists();

        if (! $stillActive) {
            Meja::query()
                ->where('meja_id', $order->meja_id)
                ->where('status_meja', 'terisi')
                ->update(['status_meja' => 'tersedia']);
        }
    }

    public function calculateTotalTagihan(Order $order): float
    {
        $order->loadMissing('delivery');
        $biayaAntar = (float) ($order->delivery?->biaya_antar ?? 0);

        return round(($order->gross_amount - $order->diskon_amount) + $biayaAntar, 2);
    }

    private function generateNextNomorOrder(): string
    {
        $lastOrder = Order::withoutGlobalScope('warung')
            ->lockForUpdate()
            ->orderByDesc('order_id')
            ->first();

        $nextNumber = 1;
        if ($lastOrder && preg_match('/WRG-(\d+)/', $lastOrder->nomor_order, $m)) {
            $nextNumber = ((int) $m[1]) + 1;
        } elseif ($lastOrder) {
            $nextNumber = $lastOrder->order_id + 1;
        }

        $pad = max(3, strlen((string) $nextNumber));

        return 'WRG-'.str_pad((string) $nextNumber, $pad, '0', STR_PAD_LEFT);
    }

    private function generateUniquePublicToken(): string
    {
        do {
            $token = Str::random(32);
        } while (Order::withoutGlobalScope('warung')->where('public_token', $token)->exists());

        return $token;
    }
}
