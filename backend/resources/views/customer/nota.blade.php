<x-customer-layout :title="'Nota Pesanan — ' . $order->nomor_order">
    @php
        $layananLabel = match($order->fulfillment_method) {
            'dine_in' => 'Makan di tempat',
            'takeaway' => 'Bungkus',
            'self_delivery' => 'Antar',
            default => $order->fulfillment_method,
        };
        $kasirNama = $payment?->verifiedBy?->nama ?? $order->kasir?->nama ?? 'Kasir Warung';
        $metodeLabel = strtoupper($payment?->metode_pembayaran ?? 'TUNAI');
        $waktuBayarText = $payment?->waktu_bayar
            ? $payment->waktu_bayar->timezone('Asia/Jakarta')->format('d M Y, H:i') . ' WIB'
            : ($order->waktu_pesan?->timezone('Asia/Jakarta')->format('d M Y, H:i') . ' WIB');
    @endphp

    <header class="sticky top-0 z-30 bg-light-surface-container-lowest border-b border-light-outline-variant px-4 py-3 flex items-center justify-between">
        <div>
            <p class="text-xs font-semibold text-light-primary">Nota Digital</p>
            <h1 class="text-base font-bold text-light-on-surface">{{ $order->nomor_order }}</h1>
        </div>
        <span class="px-3 py-1 rounded-full text-xs font-bold {{ ($payment?->status_pembayaran === 'paid' || $payment?->status_pembayaran === 'settled') ? 'bg-status-ready-bg text-status-ready-text' : 'bg-status-process-bg text-status-process-text' }}">
            {{ ($payment?->status_pembayaran === 'paid' || $payment?->status_pembayaran === 'settled') ? 'Lunas' : 'Menunggu Verifikasi' }}
        </span>
    </header>

    <main class="flex-1 px-4 pt-4 pb-32 flex flex-col gap-4">
        <article class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-5 shadow-xs flex flex-col gap-4">
            <div class="text-center border-b border-dashed border-light-outline-variant pb-4">
                <h2 class="text-lg font-bold text-light-on-surface">{{ $warung?->nama_warung ?? 'Dhahariyen' }}</h2>
                @if($warung?->alamat)
                    <p class="text-xs text-light-on-surface-variant mt-0.5">{{ $warung->alamat }}</p>
                @endif
                @if($warung?->no_hp)
                    <p class="text-xs text-light-on-surface-variant">Telp: {{ $warung->no_hp }}</p>
                @endif
            </div>

            <dl class="grid grid-cols-2 gap-y-2 text-xs">
                <dt class="text-light-on-surface-variant">Nomor Order</dt>
                <dd class="text-right font-bold">{{ $order->nomor_order }}</dd>

                <dt class="text-light-on-surface-variant">Waktu Bayar</dt>
                <dd class="text-right font-semibold">{{ $waktuBayarText }}</dd>

                <dt class="text-light-on-surface-variant">Layanan</dt>
                <dd class="text-right font-semibold">{{ $layananLabel }} • {{ $meja->nomor_meja }}</dd>

                <dt class="text-light-on-surface-variant">Metode Bayar</dt>
                <dd class="text-right font-semibold">{{ $metodeLabel }}</dd>

                <dt class="text-light-on-surface-variant">Kasir</dt>
                <dd class="text-right font-semibold">{{ $kasirNama }}</dd>
            </dl>

            <div class="border-t border-dashed border-light-outline-variant pt-3">
                <h3 class="text-xs font-bold text-light-on-surface-variant uppercase mb-2">Rincian Item</h3>
                <ul class="flex flex-col gap-2 text-sm">
                    @foreach($order->items as $item)
                        <li class="flex items-start justify-between gap-2">
                            <div>
                                <p class="font-semibold text-light-on-surface">{{ $item->qty }}x {{ $item->menu?->nama_menu }}</p>
                                @if($item->varian)
                                    <p class="text-xs text-light-on-surface-variant">{{ $item->varian->nama_varian }}</p>
                                @endif
                            </div>
                            <span class="font-semibold tabular-nums">Rp {{ number_format($item->subtotal, 0, ',', '.') }}</span>
                        </li>
                    @endforeach
                </ul>
            </div>

            <div class="border-t border-dashed border-light-outline-variant pt-3 flex flex-col gap-1.5 text-sm">
                <div class="flex justify-between">
                    <span class="text-light-on-surface-variant">Subtotal</span>
                    <span class="font-semibold tabular-nums">Rp {{ number_format($order->gross_amount, 0, ',', '.') }}</span>
                </div>
                @if($order->diskon_amount > 0)
                    <div class="flex justify-between">
                        <span class="text-light-on-surface-variant">Diskon</span>
                        <span class="font-semibold tabular-nums">-Rp {{ number_format($order->diskon_amount, 0, ',', '.') }}</span>
                    </div>
                @endif
                @if($biayaAntar > 0)
                    <div class="flex justify-between">
                        <span class="text-light-on-surface-variant">Biaya Antar</span>
                        <span class="font-semibold tabular-nums">Rp {{ number_format($biayaAntar, 0, ',', '.') }}</span>
                    </div>
                @endif
                <div class="flex justify-between text-base font-bold pt-2 border-t border-light-outline-variant">
                    <span>Total</span>
                    <span class="text-light-primary tabular-nums">Rp {{ number_format($totalBayar, 0, ',', '.') }}</span>
                </div>
            </div>
        </article>
    </main>

    <footer class="fixed bottom-0 inset-x-0 z-40 flex justify-center">
        <div class="w-full max-w-[430px] bg-light-surface-container-lowest border-t border-light-outline-variant p-4 flex flex-col gap-2">
            <a href="{{ route('customer.nota.pdf', ['kode_qr' => $meja->kode_qr, 'nomor' => $order->nomor_order, 'token' => $token]) }}"
                data-testid="btn-unduh-nota"
                class="w-full min-h-[48px] rounded-xl bg-brand-green text-white font-bold text-sm inline-flex items-center justify-center">
                Unduh Nota (PDF)
            </a>
            <a href="{{ route('customer.menu', ['kode_qr' => $meja->kode_qr]) }}"
                data-testid="btn-pesan-lagi"
                class="w-full min-h-[44px] rounded-xl border border-light-outline-variant bg-white text-light-on-surface font-semibold text-sm inline-flex items-center justify-center">
                Pesan Lagi
            </a>
        </div>
    </footer>
</x-customer-layout>
