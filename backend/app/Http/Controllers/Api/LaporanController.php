<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\KasirShift;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Payment;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Gate;

class LaporanController extends Controller
{
    public function ringkasan(Request $request): JsonResponse
    {
        Gate::authorize('access-laporan');

        [$periode, $start, $end] = $this->resolvePeriode($request->query('periode', 'hari'));

        $orders = Order::query()
            ->where('order_status', '!=', 'cancelled')
            ->whereBetween('waktu_pesan', [$start, $end])
            ->get();

        $orderIds = $orders->pluck('order_id');

        $totalGross = round((float) $orders->sum('gross_amount'), 2);
        $totalDiskon = round((float) $orders->sum('diskon_amount'), 2);
        $totalPlatformFee = round((float) $orders->sum('platform_fee'), 2);
        $totalPayout = round((float) $orders->sum('payout_amount'), 2);

        $totalHpp = round((float) OrderItem::query()
            ->whereIn('order_id', $orderIds)
            ->selectRaw('COALESCE(SUM(qty * hpp_satuan), 0) as total_hpp')
            ->value('total_hpp'), 2);

        $paymentsByMethod = Payment::query()
            ->whereIn('order_id', $orderIds)
            ->whereIn('status_pembayaran', ['paid', 'settled'])
            ->select('metode_pembayaran', DB::raw('COUNT(*) as jumlah_transaksi'), DB::raw('SUM(jumlah_tagihan) as total'))
            ->groupBy('metode_pembayaran')
            ->get()
            ->map(fn ($row) => [
                'metode_pembayaran' => $row->metode_pembayaran,
                'jumlah_transaksi' => (int) $row->jumlah_transaksi,
                'total' => round((float) $row->total, 2),
            ]);

        $pesananAktif = Order::query()
            ->whereIn('order_status', ['pending', 'accepted', 'preparing', 'ready'])
            ->count();

        return response()->json([
            'data' => [
                'periode' => $periode,
                'mulai' => $start->toIso8601String(),
                'selesai' => $end->toIso8601String(),
                'jumlah_pesanan' => $orders->count(),
                'pesanan_aktif' => $pesananAktif,
                'total_omzet' => $totalGross,
                'total_diskon' => $totalDiskon,
                'total_platform_fee' => $totalPlatformFee,
                'total_dana_bersih' => $totalPayout,
                'total_hpp' => $totalHpp,
                'estimasi_laba_kotor' => round($totalPayout - $totalHpp, 2),
                'pembayaran_per_metode' => $paymentsByMethod,
            ],
        ]);
    }

    public function danaBersih(Request $request): JsonResponse
    {
        Gate::authorize('access-laporan');

        [$periode, $start, $end] = $this->resolvePeriode($request->query('periode', 'hari'));

        $perKanal = Order::query()
            ->where('order_status', '!=', 'cancelled')
            ->whereBetween('waktu_pesan', [$start, $end])
            ->select(
                'order_channel',
                DB::raw('COUNT(*) as jumlah_pesanan'),
                DB::raw('SUM(gross_amount) as gross_amount'),
                DB::raw('SUM(diskon_amount) as diskon_amount'),
                DB::raw('SUM(platform_fee) as platform_fee'),
                DB::raw('SUM(payout_amount) as payout_amount')
            )
            ->groupBy('order_channel')
            ->get()
            ->map(fn ($r) => [
                'order_channel' => $r->order_channel,
                'jumlah_pesanan' => (int) $r->jumlah_pesanan,
                'gross_amount' => round((float) $r->gross_amount, 2),
                'diskon_amount' => round((float) $r->diskon_amount, 2),
                'platform_fee' => round((float) $r->platform_fee, 2),
                'payout_amount' => round((float) $r->payout_amount, 2),
            ]);

        return response()->json([
            'data' => [
                'periode' => $periode,
                'mulai' => $start->toIso8601String(),
                'selesai' => $end->toIso8601String(),
                'gross_amount' => round((float) $perKanal->sum('gross_amount'), 2),
                'diskon_amount' => round((float) $perKanal->sum('diskon_amount'), 2),
                'platform_fee' => round((float) $perKanal->sum('platform_fee'), 2),
                'payout_amount' => round((float) $perKanal->sum('payout_amount'), 2),
                'per_kanal' => $perKanal->values(),
            ],
        ]);
    }

    public function menuTerlaris(Request $request): JsonResponse
    {
        Gate::authorize('access-laporan');

        [$periode, $start, $end] = $this->resolvePeriode($request->query('periode', 'hari'));
        $limit = max(1, min(50, $request->integer('limit', 10)));

        $rows = OrderItem::query()
            ->join('orders', 'order_items.order_id', '=', 'orders.order_id')
            ->join('menu_items', 'order_items.menu_id', '=', 'menu_items.menu_id')
            ->where('orders.warung_id', $request->user()->warung_id)
            ->where('orders.order_status', '!=', 'cancelled')
            ->whereBetween('orders.waktu_pesan', [$start, $end])
            ->select(
                'order_items.menu_id',
                'menu_items.nama_menu',
                DB::raw('SUM(order_items.qty) as total_qty'),
                DB::raw('SUM(order_items.subtotal) as total_omzet'),
                DB::raw('SUM(order_items.qty * order_items.hpp_satuan) as total_hpp')
            )
            ->groupBy('order_items.menu_id', 'menu_items.nama_menu')
            ->orderByDesc('total_qty')
            ->limit($limit)
            ->get()
            ->map(function ($r) {
                $omzet = round((float) $r->total_omzet, 2);
                $hpp = round((float) $r->total_hpp, 2);
                $marginPersen = $omzet > 0 ? round((($omzet - $hpp) / $omzet) * 100, 2) : 0.0;

                return [
                    'menu_id' => (int) $r->menu_id,
                    'nama_menu' => $r->nama_menu,
                    'total_qty' => (int) $r->total_qty,
                    'total_omzet' => $omzet,
                    'total_hpp' => $hpp,
                    'estimasi_margin_persen' => $marginPersen,
                ];
            });

        return response()->json([
            'data' => [
                'periode' => $periode,
                'items' => $rows,
            ],
        ]);
    }

    public function shift(Request $request): JsonResponse
    {
        Gate::authorize('access-laporan-shift');

        $query = KasirShift::query()
            ->with('user:user_id,nama,username,role,no_hp,is_active')
            ->orderByDesc('waktu_buka');

        if (! $request->user()->hasRole('owner')) {
            $query->where('user_id', $request->user()->user_id);
        }

        $shifts = $query->limit(50)->get()->map(function (KasirShift $shift) {
            $tunaiPaid = (float) Payment::query()
                ->where('shift_id', $shift->shift_id)
                ->where('metode_pembayaran', 'tunai')
                ->where('status_pembayaran', 'paid')
                ->sum('jumlah_tagihan');

            $arr = $shift->toArray();
            $arr['total_tunai_paid'] = round($tunaiPaid, 2);
            $arr['jumlah_transaksi_tunai'] = Payment::query()
                ->where('shift_id', $shift->shift_id)
                ->where('metode_pembayaran', 'tunai')
                ->where('status_pembayaran', 'paid')
                ->count();

            return $arr;
        });

        return response()->json(['data' => $shifts]);
    }

    /**
     * @return array{0: string, 1: Carbon, 2: Carbon}
     */
    private function resolvePeriode(string $periode): array
    {
        $end = now()->endOfDay();

        return match ($periode) {
            '7hari', '7_hari', 'minggu' => ['7hari', now()->subDays(6)->startOfDay(), $end],
            'bulan', '30hari' => ['bulan', now()->startOfMonth()->startOfDay(), $end],
            default => ['hari', now()->startOfDay(), $end],
        };
    }
}
