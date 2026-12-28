<x-customer-layout :title="'Status Pesanan — ' . $order->nomor_order">
    <div
        x-data="statusPage({
            nomorOrder: @js($order->nomor_order),
            token: @js($token),
            kodeQr: @js($meja->kode_qr),
            menuUrl: @js(route('customer.menu', ['kode_qr' => $meja->kode_qr])),
            notaUrl: @js(route('customer.nota', ['kode_qr' => $meja->kode_qr, 'nomor' => $order->nomor_order, 'token' => $token])),
            initialStatus: @js($order->order_status),
            initialCatatan: @js($order->catatan_umum)
        })"
        x-init="init()"
        class="flex-1 flex flex-col"
    >
        <header class="sticky top-0 z-30 bg-light-surface-container-lowest border-b border-light-outline-variant px-4 py-3 flex items-center justify-between">
            <div>
                <p class="text-xs font-semibold text-light-primary">{{ $warung?->nama_warung ?? 'Dhahariyen' }} • {{ $meja->nomor_meja }}</p>
                <h1 class="text-base font-bold text-light-on-surface" x-text="`Pesanan ${nomorOrder}`">Pesanan {{ $order->nomor_order }}</h1>
            </div>
            <span class="px-3 py-1 rounded-full text-xs font-bold" :class="statusBadgeClass" x-text="statusLabel"></span>
        </header>

        <!-- Banner Gangguan Koneksi -->
        <div x-show="networkError" x-cloak role="alert" class="bg-status-cancel-bg text-status-cancel-text px-4 py-2 text-xs font-semibold flex items-center justify-between">
            <span>Koneksi terputus saat memperbarui status.</span>
            <button type="button" @click="pollNow()" class="underline min-h-[32px] px-2">Coba lagi</button>
        </div>

        <main class="flex-1 px-4 pt-4 pb-32 flex flex-col gap-4">
            <!-- Status Batal -->
            <section x-show="orderStatus === 'cancelled'" x-cloak class="rounded-2xl bg-status-cancel-bg text-status-cancel-text p-5">
                <h2 class="text-lg font-bold">Pesanan Dibatalkan</h2>
                <p class="text-sm mt-1" x-text="catatanUmum || 'Pesanan dibatalkan oleh pihak warung.'"></p>
            </section>

            <!-- Stepper Status -->
            <section x-show="orderStatus !== 'cancelled'" aria-label="Tahapan pesanan" class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-5 shadow-xs">
                <div class="flex items-center justify-between mb-4">
                    <h2 class="text-sm font-bold text-light-on-surface">Progres Pesanan</h2>
                    <span class="text-xs font-semibold text-light-primary" x-text="`Estimasi ${estimasiMin}–${estimasiMax} menit`"></span>
                </div>

                <ol class="flex flex-col gap-3">
                    <template x-for="(step, idx) in steps" :key="step.key">
                        <li class="flex items-center gap-3">
                            <span
                                class="w-8 h-8 rounded-full flex items-center justify-center text-xs font-bold shrink-0"
                                :class="stepIndex >= idx ? 'bg-light-primary text-light-on-primary' : 'bg-light-surface-container text-light-on-surface-variant'"
                                x-text="stepIndex >= idx ? '✓' : (idx + 1)"
                            ></span>
                            <div class="flex-1">
                                <p class="text-sm font-bold" :class="stepIndex >= idx ? 'text-light-on-surface' : 'text-light-on-surface-variant'" x-text="step.label"></p>
                                <p class="text-xs text-light-on-surface-variant" x-text="step.desc"></p>
                            </div>
                        </li>
                    </template>
                </ol>
            </section>

            <!-- Status Pembayaran -->
            <section class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4 flex items-center justify-between">
                <div>
                    <p class="text-xs text-light-on-surface-variant">Status Pembayaran</p>
                    <p class="text-sm font-bold text-light-on-surface mt-0.5" x-text="paymentLabel"></p>
                </div>
                <span class="px-3 py-1 rounded-full text-xs font-bold" :class="paymentBadgeClass" x-text="paymentShort"></span>
            </section>

            <!-- Status Pengantaran bila Antar -->
            <section x-show="deliveryStatus" x-cloak class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4">
                <p class="text-xs text-light-on-surface-variant">Status Pengantaran</p>
                <p class="text-sm font-bold text-light-primary mt-0.5" x-text="deliveryStatusLabel"></p>
            </section>

            <!-- Rincian Pesanan -->
            <section class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4">
                <h2 class="text-sm font-bold text-light-on-surface mb-2">Rincian Item</h2>
                <ul class="divide-y divide-light-outline-variant/60 text-sm">
                    <template x-for="item in items" :key="item.order_item_id">
                        <li class="py-2 flex items-start justify-between gap-2">
                            <div>
                                <p class="font-semibold" x-text="`${item.qty}x ${item.nama_menu}`"></p>
                                <p x-show="item.nama_varian" class="text-xs text-light-on-surface-variant" x-text="item.nama_varian"></p>
                            </div>
                            <span class="font-semibold tabular-nums" x-text="formatRp(item.subtotal)"></span>
                        </li>
                    </template>
                </ul>
                <div class="border-t border-light-outline-variant pt-2.5 mt-2 flex justify-between text-base font-bold">
                    <span>Total</span>
                    <span class="text-light-primary tabular-nums" x-text="formatRp(totalBayar)"></span>
                </div>
            </section>
        </main>

        <!-- Aksi Bawah -->
        <footer class="fixed bottom-0 inset-x-0 z-40 flex justify-center">
            <div class="w-full max-w-[430px] bg-light-surface-container-lowest border-t border-light-outline-variant p-4 flex flex-col gap-2">
                <a
                    data-testid="btn-lihat-nota"
                    :href="orderStatus === 'completed' ? notaUrl : '#'"
                    @click.prevent="if (orderStatus === 'completed') window.location.href = notaUrl"
                    :aria-disabled="orderStatus !== 'completed'"
                    :class="orderStatus === 'completed' ? 'bg-light-primary text-light-on-primary hover:bg-light-primary-container' : 'bg-light-surface-container text-light-on-surface-variant cursor-not-allowed'"
                    class="w-full min-h-[48px] rounded-xl font-bold text-base inline-flex items-center justify-center">
                    <span x-text="orderStatus === 'completed' ? 'Lihat Nota Pesanan' : 'Lihat Nota (Tersedia setelah Selesai)'"></span>
                </a>
                <a :href="menuUrl"
                    class="w-full min-h-[44px] rounded-xl border border-light-outline-variant bg-white text-light-on-surface font-semibold text-sm inline-flex items-center justify-center">
                    Pesan Tambahan
                </a>
            </div>
        </footer>
    </div>

    <script>
        function statusPage(cfg) {
            return {
                nomorOrder: cfg.nomorOrder,
                token: cfg.token,
                menuUrl: cfg.menuUrl,
                notaUrl: cfg.notaUrl,
                orderStatus: cfg.initialStatus,
                catatanUmum: cfg.initialCatatan,
                paymentStatus: 'unpaid',
                klaimBayarAt: null,
                deliveryStatus: null,
                items: [],
                totalBayar: 0,
                estimasiMin: 10,
                estimasiMax: 15,
                networkError: false,
                steps: [
                    { key: 'accepted', label: 'Diterima', desc: 'Pesanan masuk ke sistem warung' },
                    { key: 'preparing', label: 'Sedang Dimasak', desc: 'Dapur sedang menyiapkan hidangan Anda' },
                    { key: 'ready', label: 'Siap Disajikan', desc: 'Makanan siap diantar atau diambil' },
                    { key: 'completed', label: 'Selesai', desc: 'Pesanan telah diterima' }
                ],

                init() {
                    this.pollNow();
                    setInterval(() => this.pollNow(), 5000);
                },
                formatRp(v) { return window.warungkuFormatRp(v); },
                get stepIndex() {
                    return ({ pending: 0, accepted: 0, preparing: 1, ready: 2, completed: 3 })[this.orderStatus] ?? 0;
                },
                get statusLabel() {
                    return ({
                        pending: 'Diterima',
                        accepted: 'Diterima',
                        preparing: 'Sedang Dimasak',
                        ready: 'Siap Disajikan',
                        completed: 'Selesai',
                        cancelled: 'Dibatalkan'
                    })[this.orderStatus] || this.orderStatus;
                },
                get statusBadgeClass() {
                    return ({
                        pending: 'bg-status-pending-bg text-status-pending-text',
                        accepted: 'bg-status-accepted-bg text-status-accepted-text',
                        preparing: 'bg-status-process-bg text-status-process-text',
                        ready: 'bg-status-ready-bg text-status-ready-text',
                        completed: 'bg-status-done-bg text-status-done-text',
                        cancelled: 'bg-status-cancel-bg text-status-cancel-text'
                    })[this.orderStatus] || 'bg-status-pending-bg text-status-pending-text';
                },
                get paymentLabel() {
                    if (this.paymentStatus === 'paid' || this.paymentStatus === 'settled') return 'Sudah diverifikasi kasir';
                    if (this.klaimBayarAt) return 'Menunggu verifikasi kasir';
                    return 'Belum dibayar';
                },
                get paymentShort() {
                    if (this.paymentStatus === 'paid' || this.paymentStatus === 'settled') return 'Lunas';
                    if (this.klaimBayarAt) return 'Verifikasi';
                    return 'Belum Bayar';
                },
                get paymentBadgeClass() {
                    if (this.paymentStatus === 'paid' || this.paymentStatus === 'settled') return 'bg-status-ready-bg text-status-ready-text';
                    if (this.klaimBayarAt) return 'bg-status-process-bg text-status-process-text';
                    return 'bg-status-cancel-bg text-status-cancel-text';
                },
                get deliveryStatusLabel() {
                    return ({
                        waiting_courier: 'Menunggu penugasan kurir',
                        assigned: 'Kurir telah ditugaskan',
                        picked_up: 'Pesanan diambil kurir',
                        on_the_way: 'Sedang dalam perjalanan ke alamat Anda',
                        delivered: 'Pesanan sudah terkirim',
                        failed: 'Pengantaran terkendala, hubungi warung'
                    })[this.deliveryStatus] || '';
                },
                async pollNow() {
                    try {
                        const res = await fetch(`/api/v1/public/orders/${encodeURIComponent(this.nomorOrder)}?token=${encodeURIComponent(this.token)}`, {
                            headers: { 'Accept': 'application/json' }
                        });
                        if (!res.ok) return;
                        const json = await res.json();
                        const d = json.data;
                        this.orderStatus = d.order_status;
                        this.catatanUmum = d.catatan_umum;
                        this.items = d.items || [];
                        this.totalBayar = d.total_bayar || 0;
                        this.paymentStatus = d.payment?.status_pembayaran || 'unpaid';
                        this.klaimBayarAt = d.payment?.klaim_bayar_at || null;
                        this.deliveryStatus = d.delivery?.delivery_status || null;
                        if (d.estimasi_menit) {
                            this.estimasiMin = d.estimasi_menit.min;
                            this.estimasiMax = d.estimasi_menit.max;
                        }
                        this.networkError = false;
                    } catch {
                        this.networkError = true;
                    }
                }
            };
        }
    </script>
</x-customer-layout>
