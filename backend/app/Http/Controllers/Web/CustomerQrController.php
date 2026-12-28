<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\JamOperasional;
use App\Models\KategoriMenu;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\Order;
use App\Models\WarungSetting;
use App\Support\DeliveryQr;
use App\Support\WarungContext;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Illuminate\View\View;

class CustomerQrController extends Controller
{
    private const HARI_LABELS = [
        1 => 'Senin',
        2 => 'Selasa',
        3 => 'Rabu',
        4 => 'Kamis',
        5 => 'Jumat',
        6 => 'Sabtu',
        7 => 'Minggu',
    ];

    public function menu(string $kodeQr): View|Response
    {
        $check = $this->resolveMejaAndWarung($kodeQr);
        if ($check instanceof Response) {
            return $check;
        }

        ['meja' => $meja, 'warung' => $warung, 'jadwal' => $jadwal, 'isDeliveryQr' => $isDeliveryQr] = $check;

        return WarungContext::runWith($meja->warung_id, function () use ($meja, $warung, $jadwal, $isDeliveryQr): View {
            $kategoris = KategoriMenu::query()->orderBy('kategori_id')->get();
            $menus = MenuItem::query()
                ->with(['kategori', 'varians' => fn ($q) => $q->orderBy('varian_id')])
                ->orderBy('menu_id')
                ->get()
                ->map(fn (MenuItem $m) => [
                    'menu_id' => $m->menu_id,
                    'kategori_id' => $m->kategori_id,
                    'nama_kategori' => $m->kategori?->nama_kategori ?? 'Lainnya',
                    'nama_menu' => $m->nama_menu,
                    'deskripsi' => $m->deskripsi,
                    'harga_dasar' => $m->harga_dasar,
                    'is_tersedia' => $m->is_tersedia,
                    'gambar_url' => $m->gambar_url,
                    'varians' => $m->varians->map(fn ($v) => [
                        'varian_id' => $v->varian_id,
                        'nama_varian' => $v->nama_varian,
                        'tambahan_harga' => $v->tambahan_harga,
                        'is_tersedia' => $v->is_tersedia,
                    ])->values()->all(),
                ])->values();

            $allSoldOut = $menus->isNotEmpty() && $menus->every(fn ($m) => ! $m['is_tersedia']);

            return view('customer.menu', [
                'meja' => $meja,
                'warung' => $warung,
                'jadwal' => $jadwal,
                'kategoris' => $kategoris,
                'menus' => $menus,
                'allSoldOut' => $allSoldOut,
                'isDeliveryQr' => $isDeliveryQr,
            ]);
        });
    }

    public function keranjang(string $kodeQr): View|Response
    {
        $check = $this->resolveMejaAndWarung($kodeQr);
        if ($check instanceof Response) {
            return $check;
        }

        ['meja' => $meja, 'warung' => $warung, 'isDeliveryQr' => $isDeliveryQr] = $check;

        return view('customer.keranjang', [
            'meja' => $meja,
            'warung' => $warung,
            'isDeliveryQr' => $isDeliveryQr,
        ]);
    }

    public function bayarQris(Request $request, string $kodeQr, string $nomor): View|Response
    {
        $meja = $this->findMejaOrDeliveryQr($kodeQr);
        if (! $meja) {
            return $this->unavailable('qr_invalid', 'Kode QR Tidak Valid', 'Pastikan Anda memindai kode QR resmi dari warung.', 404);
        }

        return WarungContext::runWith($meja->warung_id, function () use ($request, $meja, $nomor): View|Response {
            $order = $this->authorizeOrder($request, $nomor);
            if ($order instanceof Response) {
                return $order;
            }

            $warung = WarungSetting::current();
            $payment = $order->payments()->latest('payment_id')->first();
            $biayaAntar = (float) ($order->delivery?->biaya_antar ?? 0);
            $totalBayar = round(($order->gross_amount - $order->diskon_amount) + $biayaAntar, 2);

            return view('customer.bayar-qris', [
                'meja' => $meja,
                'warung' => $warung,
                'order' => $order,
                'payment' => $payment,
                'totalBayar' => $totalBayar,
                'token' => (string) $request->query('token'),
            ]);
        });
    }

    public function status(Request $request, string $kodeQr, string $nomor): View|Response
    {
        $meja = $this->findMejaOrDeliveryQr($kodeQr);
        if (! $meja) {
            return $this->unavailable('qr_invalid', 'Kode QR Tidak Valid', 'Kode QR tidak ditemukan.', 404);
        }

        return WarungContext::runWith($meja->warung_id, function () use ($request, $meja, $nomor): View|Response {
            $order = $this->authorizeOrder($request, $nomor);
            if ($order instanceof Response) {
                return $order;
            }

            $order->load(['items.menu', 'items.varian', 'payments', 'delivery', 'meja']);
            $warung = WarungSetting::current();

            return view('customer.status', [
                'meja' => $meja,
                'warung' => $warung,
                'order' => $order,
                'token' => (string) $request->query('token'),
            ]);
        });
    }

    public function nota(Request $request, string $kodeQr, string $nomor): View|Response
    {
        $meja = $this->findMejaOrDeliveryQr($kodeQr);
        if (! $meja) {
            return $this->unavailable('qr_invalid', 'Kode QR Tidak Valid', 'Kode QR tidak ditemukan.', 404);
        }

        return WarungContext::runWith($meja->warung_id, function () use ($request, $meja, $nomor): View|Response {
            $order = $this->authorizeOrder($request, $nomor);
            if ($order instanceof Response) {
                return $order;
            }

            $order->load(['items.menu', 'items.varian', 'payments.verifiedBy:user_id,nama', 'delivery', 'meja', 'kasir:user_id,nama']);
            $warung = WarungSetting::current();
            $payment = $order->payments->last();
            $biayaAntar = (float) ($order->delivery?->biaya_antar ?? 0);
            $totalBayar = round(($order->gross_amount - $order->diskon_amount) + $biayaAntar, 2);

            return view('customer.nota', [
                'meja' => $meja,
                'warung' => $warung,
                'order' => $order,
                'payment' => $payment,
                'biayaAntar' => $biayaAntar,
                'totalBayar' => $totalBayar,
                'token' => (string) $request->query('token'),
            ]);
        });
    }

    public function notaPdf(Request $request, string $kodeQr, string $nomor): Response
    {
        $view = $this->nota($request, $kodeQr, $nomor);
        if ($view instanceof Response) {
            return $view;
        }

        // Teks nota disusun di view supaya halaman dan PDF selalu sama.
        $teks = view('customer.nota-teks', $view->getData())->render();
        $nama = 'nota-' . preg_replace('/[^A-Za-z0-9_-]/', '', $nomor) . '.pdf';

        return response(app(\App\Services\NotaPdfService::class)->render(html_entity_decode($teks, ENT_QUOTES)), 200, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => "attachment; filename=\"{$nama}\"",
        ]);
    }

    private function findMejaOrDeliveryQr(string $kodeQr): ?Meja
    {
        $deliveryWarungId = DeliveryQr::parseWarungId($kodeQr);
        if ($deliveryWarungId !== null) {
            return WarungSetting::query()->whereKey($deliveryWarungId)->exists()
                ? DeliveryQr::virtualMeja($deliveryWarungId)
                : null;
        }

        return Meja::withoutGlobalScope('warung')->where('kode_qr', $kodeQr)->first();
    }

    private function resolveMejaAndWarung(string $kodeQr): array|Response
    {
        $isDeliveryQr = DeliveryQr::isDeliveryCode($kodeQr);
        $meja = $this->findMejaOrDeliveryQr($kodeQr);
        if (! $meja) {
            return $this->unavailable(
                'qr_invalid',
                'Kode QR Tidak Valid',
                'Kode QR tidak dikenali. Silakan pindai ulang QR resmi warung atau hubungi kasir.',
                404
            );
        }

        return WarungContext::runWith($meja->warung_id, function () use ($meja, $isDeliveryQr): array|Response {
            if (! $isDeliveryQr && $meja->status_meja === 'nonaktif') {
                return $this->unavailable(
                    'meja_nonaktif',
                    'Meja Sedang Tidak Aktif',
                    "{$meja->nomor_meja} sedang dinonaktifkan sementara. Silakan pindah ke meja lain atau pesan di kasir.",
                    422
                );
            }

            $warung = WarungSetting::current();
            $jadwal = JamOperasional::query()->orderBy('hari')->get();
            $todayIso = (int) now()->dayOfWeekIso;
            $todaySchedule = $jadwal->firstWhere('hari', $todayIso);

            if (! $warung || ! $warung->is_open || ($todaySchedule && $todaySchedule->is_libur)) {
                return $this->unavailable(
                    'warung_tutup',
                    'Warung Sedang Tutup',
                    'Maaf, warung belum menerima pesanan saat ini. Silakan lihat jadwal jam buka kami di bawah.',
                    200,
                    $warung,
                    $jadwal
                );
            }

            if ($isDeliveryQr && ! $warung->menerima_antar) {
                return $this->unavailable(
                    'antar_nonaktif',
                    'Layanan Pesan Antar Nonaktif',
                    'Maaf, warung sedang tidak menerima pesanan pengantaran saat ini.',
                    200,
                    $warung,
                    $jadwal
                );
            }

            return [
                'meja' => $meja,
                'warung' => $warung,
                'jadwal' => $jadwal,
                'isDeliveryQr' => $isDeliveryQr,
            ];
        });
    }

    private function authorizeOrder(Request $request, string $nomor): Order|Response
    {
        $token = (string) $request->query('token', '');
        $order = Order::query()->where('nomor_order', $nomor)->first();

        if (! $order) {
            return $this->unavailable('not_found', 'Pesanan Tidak Ditemukan', 'Nomor pesanan tidak ditemukan.', 404);
        }

        if ($token === '' || ! hash_equals($order->public_token, $token)) {
            return $this->unavailable('forbidden', 'Akses Ditolak', 'Tautan pesanan memerlukan token akses yang sah.', 403);
        }

        return $order;
    }

    private function unavailable(
        string $reason,
        string $title,
        string $message,
        int $status,
        ?WarungSetting $warung = null,
        mixed $jadwal = null
    ): Response {
        return response()->view('customer.unavailable', [
            'reason' => $reason,
            'title' => $title,
            'message' => $message,
            'warung' => $warung ?? WarungSetting::current(),
            'jadwal' => $jadwal ?? JamOperasional::query()->orderBy('hari')->get(),
            'hariLabels' => self::HARI_LABELS,
        ], $status);
    }
}
