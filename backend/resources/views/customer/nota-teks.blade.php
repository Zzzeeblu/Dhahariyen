@php
    $rp = fn ($n) => 'Rp ' . number_format($n, 0, ',', '.');
    $waktu = ($payment?->waktu_bayar ?? $order->waktu_pesan)?->timezone('Asia/Jakarta')->format('d M Y, H:i') . ' WIB';
    $lunas = in_array($payment?->status_pembayaran, ['paid', 'settled'], true);
    $lines = [
        $warung?->nama_warung ?? 'Dhahariyen',
        $warung?->alamat ?? '',
        'NOTA ' . $order->nomor_order,
        'Waktu : ' . $waktu,
        'Meja  : ' . $meja->nomor_meja,
        'Metode: ' . strtoupper($payment?->metode_pembayaran ?? 'TUNAI'),
        'Status: ' . ($lunas ? 'Lunas' : 'Menunggu Verifikasi'),
        str_repeat('-', 36),
    ];
    foreach ($order->items as $it) {
        $var = $it->varian ? " ({$it->varian->nama_varian})" : '';
        $lines[] = "{$it->qty}x {$it->menu?->nama_menu}{$var}";
        $lines[] = str_pad($rp($it->subtotal), 36, ' ', STR_PAD_LEFT);
    }
    $lines[] = str_repeat('-', 36);
    if ($order->diskon_amount > 0) {
        $lines[] = 'Diskon: -' . $rp($order->diskon_amount);
    }
    if ($biayaAntar > 0) {
        $lines[] = 'Biaya Antar: ' . $rp($biayaAntar);
    }
    $lines[] = 'TOTAL: ' . $rp($totalBayar);
@endphp
{!! implode("\n", $lines) !!}