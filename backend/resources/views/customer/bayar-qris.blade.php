<x-customer-layout :title="'Bayar QRIS — ' . $order->nomor_order">
    <div
        x-data="qrisPage({
            nomorOrder: @js($order->nomor_order),
            token: @js($token),
            statusUrl: @js(route('customer.status', ['kode_qr' => $meja->kode_qr, 'nomor' => $order->nomor_order, 'token' => $token])),
            qrisUrl: @js($warung?->qris_image_url),
            initialClaimed: @js($payment?->klaim_bayar_at !== null),
            initialStatus: @js($payment?->status_pembayaran ?? 'unpaid'),
            initialProofUrl: @js($payment?->bukti_pembayaran_url)
        })"
        x-init="init()"
        class="flex-1 flex flex-col"
    >
        <header class="sticky top-0 z-30 bg-light-surface-container-lowest border-b border-light-outline-variant px-4 py-3 flex items-center justify-between">
            <div>
                <p class="text-xs font-semibold text-light-primary">{{ $order->nomor_order }}</p>
                <h1 class="text-base font-bold text-light-on-surface">Bayar QRIS</h1>
            </div>
            <span class="px-3 py-1 rounded-full bg-status-process-bg text-status-process-text text-xs font-bold tabular-nums" x-text="countdownLabel"></span>
        </header>

        <main class="flex-1 px-4 pt-5 pb-28 flex flex-col gap-4">
            <section class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-5 text-center shadow-xs">
                <p class="text-xs font-semibold text-light-on-surface-variant">Total Pembayaran</p>
                <p class="text-3xl font-bold text-light-primary tabular-nums mt-1">
                    Rp {{ number_format($totalBayar, 0, ',', '.') }}
                </p>
                <p class="text-xs text-light-on-surface-variant mt-1">{{ $warung?->nama_warung ?? 'Dhahariyen' }} • {{ $meja->nomor_meja }}</p>

                <!-- Gambar QRIS -->
                @php($qrisDisplayUrl = $warung?->qris_image_url)
                <div class="my-5 flex justify-center">
                    @if($qrisDisplayUrl)
                        <img id="qris-img" src="{{ $qrisDisplayUrl }}" alt="QRIS {{ $warung->nama_warung }}" loading="lazy" class="w-60 h-60 object-contain rounded-xl border border-light-outline-variant p-2 bg-white">
                    @else
                        <div class="w-60 h-60 rounded-xl border-2 border-dashed border-light-outline-variant bg-light-surface-container-low flex flex-col items-center justify-center p-4 text-center">
                            <svg class="w-24 h-24 text-light-primary" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                <path d="M3 3h8v8H3V3zm2 2v4h4V5H5zm8-2h8v8h-8V3zm2 2v4h4V5h-4zM3 13h8v8H3v-8zm2 2v4h4v-4H5zm10 0h2v2h-2v-2zm-2 2h2v2h-2v-2zm4 0h2v2h-2v-2zm-2 2h2v2h-2v-2zm4-6h2v4h-2v-4z"/>
                            </svg>
                            <p class="text-xs font-semibold text-light-on-surface mt-2">QRIS {{ $warung?->nama_warung ?? 'Dhahariyen' }}</p>
                            <p class="text-[11px] text-light-on-surface-variant mt-0.5">Pindai QRIS di meja / kasir untuk membayar</p>
                        </div>
                    @endif
                </div>

                <!-- Status Verifikasi Real -->
                <div class="mb-4">
                    <template x-if="paymentStatus === 'paid'">
                        <span class="inline-flex items-center px-3.5 py-1.5 rounded-full bg-status-ready-bg text-status-ready-text text-xs font-bold">
                            Pembayaran Lunas (Terverifikasi Kasir)
                        </span>
                    </template>
                    <template x-if="paymentStatus !== 'paid' && claimed">
                        <span data-testid="badge-menunggu-verifikasi" class="inline-flex items-center px-3.5 py-1.5 rounded-full bg-status-process-bg text-status-process-text text-xs font-bold">
                            Menunggu verifikasi kasir
                        </span>
                    </template>
                    <template x-if="paymentStatus !== 'paid' && !claimed">
                        <span class="inline-flex items-center px-3.5 py-1.5 rounded-full bg-status-pending-bg text-status-pending-text text-xs font-semibold">
                            Belum dibayar
                        </span>
                    </template>
                </div>

                @if($qrisDisplayUrl)
                    <a href="{{ $qrisDisplayUrl }}" download="qris-{{ \Illuminate\Support\Str::slug($warung->nama_warung) }}.png"
                        class="w-full min-h-[44px] px-4 rounded-xl border border-light-outline-variant bg-light-surface-container-low text-light-on-surface text-sm font-semibold inline-flex items-center justify-center">
                        Simpan Gambar QR
                    </a>
                @else
                    <button type="button" @click="downloadPlaceholderQr()"
                        class="w-full min-h-[44px] px-4 rounded-xl border border-light-outline-variant bg-light-surface-container-low text-light-on-surface text-sm font-semibold">
                        Simpan Gambar QR
                    </button>
                @endif
            </section>

            <!-- Upload Bukti Pembayaran (Wajib) -->
            <section x-show="paymentStatus !== 'paid'" class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4 flex flex-col gap-3">
                <div>
                    <h2 class="text-sm font-bold text-light-on-surface">Bukti Pembayaran <span class="text-status-cancel-text">*Wajib</span></h2>
                    <p class="text-xs text-light-on-surface-variant mt-0.5">Wajib unggah tangkapan layar transfer/QRIS sebelum konfirmasi agar kasir dapat memverifikasi.</p>
                </div>
                <label class="w-full min-h-[44px] px-4 rounded-xl border border-dashed border-light-primary text-light-primary text-sm font-semibold inline-flex items-center justify-center cursor-pointer">
                    <span x-text="proofPreview ? 'Ganti Foto Bukti Pembayaran' : 'Unggah Foto Bukti Pembayaran (Wajib)'"></span>
                    <input type="file" accept="image/jpeg,image/png,image/webp" class="hidden" @change="onPickProof($event)">
                </label>
                <p x-show="!proofPreview" class="text-xs font-semibold text-status-cancel-text">Unggah foto bukti pembayaran terlebih dahulu untuk mengaktifkan tombol konfirmasi.</p>
                <template x-if="proofPreview">
                    <div class="flex flex-col items-center gap-2">
                        <img :src="proofPreview" alt="Bukti pembayaran" class="max-h-56 rounded-xl border border-light-outline-variant object-contain bg-white">
                        <button x-show="claimed && proofDirty" type="button" :disabled="submitting" @click="claimPayment()"
                            class="w-full min-h-[44px] rounded-xl bg-light-primary text-light-on-primary text-sm font-bold disabled:opacity-60">
                            <span x-show="!submitting">Perbarui Bukti Pembayaran</span>
                            <span x-show="submitting">Mengunggah...</span>
                        </button>
                    </div>
                </template>
            </section>

            <p x-show="errorMsg" x-cloak role="alert" class="rounded-xl bg-status-cancel-bg text-status-cancel-text px-4 py-3 text-xs font-semibold" x-text="errorMsg"></p>
        </main>

        <footer class="fixed bottom-0 inset-x-0 z-40 flex justify-center">
            <div class="w-full max-w-[430px] bg-light-surface-container-lowest border-t border-light-outline-variant p-4 flex flex-col gap-2">
                <button type="button"
                    data-testid="btn-saya-sudah-bayar"
                    x-show="!claimed && paymentStatus !== 'paid'"
                    :disabled="submitting || !proofPreview"
                    @click="claimPayment()"
                    class="w-full min-h-[48px] rounded-xl bg-light-primary text-light-on-primary font-bold text-base hover:bg-light-primary-container disabled:opacity-50">
                    <span x-show="!submitting" x-text="proofPreview ? 'Saya Sudah Bayar' : 'Unggah Bukti Bayar Dulu'"></span>
                    <span x-show="submitting">Mengirim Konfirmasi...</span>
                </button>
                <a :href="statusUrl"
                    data-testid="btn-pantau-status"
                    class="w-full min-h-[48px] rounded-xl border border-light-outline-variant bg-white text-light-on-surface font-bold text-sm inline-flex items-center justify-center">
                    Pantau Status Pesanan
                </a>
            </div>
        </footer>
    </div>

    <script>
        function qrisPage(cfg) {
            return {
                nomorOrder: cfg.nomorOrder,
                token: cfg.token,
                statusUrl: cfg.statusUrl,
                claimed: cfg.initialClaimed,
                paymentStatus: cfg.initialStatus,
                proofPreview: cfg.initialProofUrl || '',
                proofDataUrl: '',
                proofDirty: false,
                secondsLeft: 15 * 60,
                submitting: false,
                errorMsg: '',

                init() {
                    setInterval(() => {
                        if (this.secondsLeft > 0) this.secondsLeft--;
                    }, 1000);
                },
                get countdownLabel() {
                    const m = String(Math.floor(this.secondsLeft / 60)).padStart(2, '0');
                    const s = String(this.secondsLeft % 60).padStart(2, '0');
                    return `Sisa ${m}:${s}`;
                },
                async onPickProof(event) {
                    const file = event.target.files?.[0];
                    if (!file) return;
                    this.errorMsg = '';
                    try {
                        const compressed = await this.compressImage(file, 960, 0.72);
                        this.proofDataUrl = compressed;
                        this.proofPreview = compressed;
                        this.proofDirty = true;
                    } catch {
                        this.errorMsg = 'Gagal memproses gambar bukti pembayaran.';
                    }
                },
                compressImage(file, maxSide, quality) {
                    return new Promise((resolve, reject) => {
                        const reader = new FileReader();
                        reader.onerror = reject;
                        reader.onload = () => {
                            const img = new Image();
                            img.onerror = reject;
                            img.onload = () => {
                                const scale = Math.min(1, maxSide / Math.max(img.width, img.height));
                                const canvas = document.createElement('canvas');
                                canvas.width = Math.max(1, Math.round(img.width * scale));
                                canvas.height = Math.max(1, Math.round(img.height * scale));
                                canvas.getContext('2d').drawImage(img, 0, 0, canvas.width, canvas.height);
                                resolve(canvas.toDataURL('image/jpeg', quality));
                            };
                            img.src = reader.result;
                        };
                        reader.readAsDataURL(file);
                    });
                },
                downloadPlaceholderQr() {
                    const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="320" height="320"><rect width="100%" height="100%" fill="#ffffff"/><text x="50%" y="50%" dominant-baseline="middle" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#006A42">QRIS Dhahariyen - ${this.nomorOrder}</text></svg>`;
                    const blob = new Blob([svg], { type: 'image/svg+xml' });
                    const a = document.createElement('a');
                    a.href = URL.createObjectURL(blob);
                    a.download = `qris-${this.nomorOrder}.svg`;
                    a.click();
                },
                async claimPayment() {
                    if (this.submitting) return;
                    if (!this.proofPreview) {
                        this.errorMsg = 'Bukti pembayaran wajib diunggah sebelum konfirmasi.';
                        return;
                    }
                    this.submitting = true;
                    this.errorMsg = '';
                    try {
                        const csrf = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || '';
                        const payload = { token: this.token };
                        if (this.proofDataUrl) {
                            payload.bukti_pembayaran_data_url = this.proofDataUrl;
                        }
                        const res = await fetch(`/api/v1/public/orders/${encodeURIComponent(this.nomorOrder)}/klaim-bayar`, {
                            method: 'POST',
                            headers: {
                                'Content-Type': 'application/json',
                                'Accept': 'application/json',
                                'X-CSRF-TOKEN': csrf
                            },
                            body: JSON.stringify(payload)
                        });
                        const json = await res.json();
                        if (!res.ok) {
                            this.errorMsg = json.message || 'Gagal mencatat klaim bayar.';
                            this.submitting = false;
                            return;
                        }
                        this.claimed = true;
                        this.proofDirty = false;
                        this.paymentStatus = json.data?.status_pembayaran || 'unpaid';
                        if (json.data?.bukti_pembayaran_url) {
                            this.proofPreview = json.data.bukti_pembayaran_url;
                        }
                    } catch {
                        this.errorMsg = 'Koneksi terputus. Coba lagi.';
                    } finally {
                        this.submitting = false;
                    }
                }
            };
        }
    </script>
</x-customer-layout>
