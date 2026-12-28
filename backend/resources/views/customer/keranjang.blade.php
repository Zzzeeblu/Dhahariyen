<x-customer-layout :title="'Keranjang & Bayar — ' . $warung->nama_warung">
    <div
        x-data="keranjangPage({
            kodeQr: @js($meja->kode_qr),
            menerimaAntar: @js((bool) $warung->menerima_antar),
            biayaAntarFlat: @js((float) $warung->biaya_antar_flat),
            isDeliveryQr: @js((bool) ($isDeliveryQr ?? false)),
            menuUrl: @js(route('customer.menu', ['kode_qr' => $meja->kode_qr]))
        })"
        x-init="init()"
        class="flex-1 flex flex-col"
    >
        <header class="sticky top-0 z-30 bg-light-surface-container-lowest border-b border-light-outline-variant px-4 py-3 flex items-center gap-3">
            <a :href="menuUrl" aria-label="Kembali ke menu" class="min-w-[44px] min-h-[44px] rounded-full bg-light-surface-container-low inline-flex items-center justify-center font-bold text-lg">
                ←
            </a>
            <div>
                <h1 class="text-base font-bold text-light-on-surface">Keranjang &amp; Bayar</h1>
                <p class="text-xs text-light-on-surface-variant">{{ $meja->nomor_meja }} • {{ $warung->nama_warung }}</p>
            </div>
        </header>

        <main class="flex-1 px-4 pt-4 pb-28 flex flex-col gap-4">
            <!-- Error Banner -->
            <div x-show="errorMsg" x-cloak role="alert" class="rounded-2xl bg-status-cancel-bg text-status-cancel-text p-4 text-sm">
                <p class="font-bold" x-text="errorMsg"></p>
                <button x-show="priceMismatch" type="button" @click="syncCartFromServer()" class="mt-2 underline font-semibold min-h-[36px]">
                    Perbarui keranjang dengan harga &amp; stok terbaru
                </button>
            </div>

            <template x-if="cart.length === 0">
                <section class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-6 text-center">
                    <p class="font-bold text-base">Keranjang masih kosong</p>
                    <p class="text-sm text-light-on-surface-variant mt-1">Pilih makanan atau minuman terlebih dahulu.</p>
                    <a :href="menuUrl" class="mt-4 inline-flex items-center justify-center min-h-[44px] px-5 rounded-xl bg-light-primary text-light-on-primary font-semibold text-sm">
                        Kembali ke Menu
                    </a>
                </section>
            </template>

            <template x-if="cart.length > 0">
                <div class="flex flex-col gap-4">
                    <!-- Daftar Item -->
                    <section aria-label="Ringkasan item" class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4 flex flex-col gap-3">
                        <h2 class="text-sm font-bold text-light-on-surface">Daftar Pesanan</h2>
                        <template x-for="(item, idx) in cart" :key="`${item.menu_id}_${item.varian_id}`">
                            <div class="border-t border-light-outline-variant/60 pt-3 first:border-t-0 first:pt-0">
                                <div class="flex items-start justify-between gap-2">
                                    <div>
                                        <p class="font-semibold text-sm text-light-on-surface" x-text="item.nama_menu"></p>
                                        <p x-show="item.nama_varian" class="text-xs text-light-on-surface-variant" x-text="item.nama_varian"></p>
                                        <p class="text-sm font-bold text-light-primary tabular-nums mt-0.5" x-text="formatRp(item.harga_satuan * item.qty)"></p>
                                    </div>
                                    <div class="inline-flex items-center gap-1.5">
                                        <button type="button" aria-label="Kurangi" @click="changeQty(idx, -1)" class="w-9 h-9 rounded-lg border border-light-outline-variant font-bold">−</button>
                                        <span class="min-w-[24px] text-center text-sm font-bold tabular-nums" x-text="item.qty"></span>
                                        <button type="button" aria-label="Tambah" @click="changeQty(idx, 1)" class="w-9 h-9 rounded-lg bg-light-primary text-light-on-primary font-bold">+</button>
                                    </div>
                                </div>
                                <label class="block mt-2">
                                    <span class="sr-only">Catatan untuk menu ini</span>
                                    <input type="text"
                                        x-model="item.catatan_item"
                                        @input="persistCart()"
                                        placeholder="Catatan item (mis. tidak pedas, tanpa bawang)"
                                        maxlength="200"
                                        class="w-full min-h-[44px] px-3 rounded-xl border border-light-outline-variant text-xs bg-light-surface-container-low">
                                </label>
                            </div>
                        </template>
                    </section>

                    <!-- Data Pelanggan & Layanan -->
                    <section aria-label="Data pelanggan" class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4 flex flex-col gap-3">
                        <h2 class="text-sm font-bold text-light-on-surface">Detail Pemesan</h2>

                        <div>
                            <label for="nama-pelanggan" class="block text-xs font-semibold text-light-on-surface-variant mb-1">Nama Anda *</label>
                            <input id="nama-pelanggan" data-testid="input-nama" type="text" x-model="namaPelanggan" required maxlength="150" placeholder="Contoh: Budi"
                                class="w-full min-h-[44px] px-3 rounded-xl border border-light-outline-variant text-sm bg-white">
                        </div>

                        <div>
                            <label for="wa-pelanggan" class="block text-xs font-semibold text-light-on-surface-variant mb-1">Nomor WhatsApp (Opsional, untuk nota)</label>
                            <input id="wa-pelanggan" data-testid="input-wa" type="tel" x-model="noWa" maxlength="30" placeholder="081234567890"
                                class="w-full min-h-[44px] px-3 rounded-xl border border-light-outline-variant text-sm bg-white">
                        </div>

                        <div>
                            <label for="catatan-dapur" class="block text-xs font-semibold text-light-on-surface-variant mb-1">Catatan untuk Dapur (Opsional)</label>
                            <textarea id="catatan-dapur" x-model="catatanUmum" rows="2" maxlength="500" placeholder="Catatan tambahan pesanan"
                                class="w-full p-3 rounded-xl border border-light-outline-variant text-sm bg-white"></textarea>
                        </div>

                        <!-- Form Pengantaran bila Antar -->
                        <template x-if="fulfillment === 'self_delivery'">
                            <div class="pt-2 border-t border-light-outline-variant flex flex-col gap-3">
                                <p class="text-xs font-bold text-light-primary">Detail Pengantaran (Ongkir <span x-text="formatRp(biayaAntarFlat)"></span>)</p>
                                <div>
                                    <label for="alamat-antar" class="block text-xs font-semibold text-light-on-surface-variant mb-1">Alamat Lengkap *</label>
                                    <textarea id="alamat-antar" x-model="alamatAntar" rows="2" required maxlength="500" placeholder="Jl. Contoh No. 10, RT 02"
                                        class="w-full p-3 rounded-xl border border-light-outline-variant text-sm bg-white"></textarea>
                                </div>
                                <div>
                                    <label for="hp-penerima" class="block text-xs font-semibold text-light-on-surface-variant mb-1">Nomor HP Penerima *</label>
                                    <input id="hp-penerima" type="tel" x-model="noHpPenerima" required maxlength="30" placeholder="081234567890"
                                        class="w-full min-h-[44px] px-3 rounded-xl border border-light-outline-variant text-sm bg-white">
                                </div>
                            </div>
                        </template>
                    </section>

                    <!-- Pilihan Pembayaran -->
                    <section aria-label="Metode pembayaran" class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4 flex flex-col gap-2.5">
                        <h2 class="text-sm font-bold text-light-on-surface">Metode Pembayaran</h2>
                        <div class="grid grid-cols-2 gap-2.5">
                            <button type="button"
                                data-testid="pay-qris"
                                @click="metode = 'qris'"
                                :aria-pressed="metode === 'qris'"
                                :class="metode === 'qris' ? 'border-light-primary bg-light-secondary-container/40 text-light-primary' : 'border-light-outline-variant bg-white text-light-on-surface'"
                                class="min-h-[48px] px-3 rounded-xl border-2 text-sm font-bold">
                                QRIS
                            </button>
                            <button type="button"
                                data-testid="pay-tunai"
                                @click="metode = 'tunai'"
                                :aria-pressed="metode === 'tunai'"
                                :class="metode === 'tunai' ? 'border-light-primary bg-light-secondary-container/40 text-light-primary' : 'border-light-outline-variant bg-white text-light-on-surface'"
                                class="min-h-[48px] px-3 rounded-xl border-2 text-sm font-bold">
                                Tunai di Kasir
                            </button>
                        </div>
                    </section>

                    <!-- Ringkasan Harga -->
                    <section class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-4 text-sm flex flex-col gap-1.5">
                        <div class="flex justify-between">
                            <span class="text-light-on-surface-variant">Subtotal</span>
                            <span class="font-semibold tabular-nums" x-text="formatRp(subtotal)"></span>
                        </div>
                        <div x-show="fulfillment === 'self_delivery'" class="flex justify-between">
                            <span class="text-light-on-surface-variant">Biaya Antar</span>
                            <span class="font-semibold tabular-nums" x-text="formatRp(biayaAntarFlat)"></span>
                        </div>
                        <div class="border-t border-light-outline-variant pt-2 mt-1 flex justify-between text-base font-bold">
                            <span>Total Bayar</span>
                            <span class="text-light-primary tabular-nums" x-text="formatRp(totalBayar)"></span>
                        </div>
                    </section>
                </div>
            </template>
        </main>

        <!-- Tombol Kirim Pesanan -->
        <footer x-show="cart.length > 0" x-cloak class="fixed bottom-0 inset-x-0 z-40 flex justify-center">
            <div class="w-full max-w-[430px] bg-light-surface-container-lowest border-t border-light-outline-variant p-4">
                <button type="button"
                    data-testid="btn-kirim-pesanan"
                    :disabled="submitting"
                    @click="submitOrder()"
                    class="w-full min-h-[48px] rounded-xl bg-light-primary text-light-on-primary font-bold text-base hover:bg-light-primary-container disabled:opacity-60">
                    <span x-show="!submitting" x-text="`Kirim Pesanan • ${formatRp(totalBayar)}`"></span>
                    <span x-show="submitting">Mengirim Pesanan...</span>
                </button>
            </div>
        </footer>
    </div>

    <script>
        function keranjangPage(cfg) {
            return {
                kodeQr: cfg.kodeQr,
                menerimaAntar: cfg.menerimaAntar,
                biayaAntarFlat: cfg.biayaAntarFlat,
                isDeliveryQr: cfg.isDeliveryQr,
                menuUrl: cfg.menuUrl,
                cart: [],
                fulfillment: cfg.isDeliveryQr ? 'self_delivery' : 'dine_in',
                metode: 'qris',
                namaPelanggan: '',
                noWa: '',
                catatanUmum: '',
                alamatAntar: '',
                noHpPenerima: '',
                submitting: false,
                clientUuid: null,
                errorMsg: '',
                priceMismatch: false,

                init() {
                    this.cart = window.warungkuReadCart(this.kodeQr);
                    if (this.isDeliveryQr) {
                        this.fulfillment = 'self_delivery';
                    } else {
                        const savedFul = localStorage.getItem(window.warungkuFulfillmentKey(this.kodeQr));
                        if (savedFul === 'dine_in' || savedFul === 'takeaway') {
                            this.fulfillment = savedFul;
                        }
                    }
                    this.clientUuid = window.warungkuUuid();
                },
                formatRp(v) { return window.warungkuFormatRp(v); },
                get subtotal() {
                    return this.cart.reduce((s, i) => s + (i.harga_satuan * i.qty), 0);
                },
                get totalBayar() {
                    return this.subtotal + (this.fulfillment === 'self_delivery' ? this.biayaAntarFlat : 0);
                },
                persistCart() {
                    window.warungkuSaveCart(this.kodeQr, this.cart);
                },
                changeQty(idx, delta) {
                    const next = this.cart[idx].qty + delta;
                    if (next <= 0) {
                        this.cart.splice(idx, 1);
                    } else {
                        this.cart[idx].qty = next;
                    }
                    this.persistCart();
                },
                async syncCartFromServer() {
                    try {
                        const res = await fetch(`/api/v1/public/meja/${encodeURIComponent(this.kodeQr)}`);
                        const json = await res.json();
                        const freshMenus = json?.data?.menu || [];
                        this.cart = this.cart.filter(item => {
                            const m = freshMenus.find(x => x.menu_id === item.menu_id && x.is_tersedia);
                            if (!m) return false;
                            const v = item.varian_id ? (m.varians || []).find(x => x.varian_id === item.varian_id && x.is_tersedia) : null;
                            if (item.varian_id && !v) return false;
                            item.harga_satuan = Number(m.harga_dasar) + Number(v ? v.tambahan_harga : 0);
                            return true;
                        });
                        this.persistCart();
                        this.errorMsg = '';
                        this.priceMismatch = false;
                        this.clientUuid = window.warungkuUuid();
                    } catch {
                        this.errorMsg = 'Gagal memperbarui data menu dari server.';
                    }
                },
                async submitOrder() {
                    if (this.submitting) return;
                    this.errorMsg = '';
                    this.priceMismatch = false;

                    if (!this.namaPelanggan.trim()) {
                        this.errorMsg = 'Nama Anda wajib diisi.';
                        return;
                    }
                    if (this.fulfillment === 'self_delivery' && (!this.alamatAntar.trim() || !this.noHpPenerima.trim())) {
                        this.errorMsg = 'Alamat lengkap dan nomor HP penerima wajib diisi untuk layanan Antar.';
                        return;
                    }

                    this.submitting = true;
                    try {
                        const payload = {
                            kode_qr: this.kodeQr,
                            client_order_uuid: this.clientUuid,
                            fulfillment_method: this.fulfillment,
                            metode_pembayaran: this.metode,
                            nama_pelanggan: this.namaPelanggan.trim(),
                            no_telepon: this.noWa.trim() || null,
                            catatan_umum: this.catatanUmum.trim() || null,
                            items: this.cart.map(i => ({
                                menu_id: i.menu_id,
                                varian_id: i.varian_id,
                                qty: i.qty,
                                catatan_item: i.catatan_item || null,
                                expected_harga_satuan: i.harga_satuan
                            }))
                        };
                        if (this.fulfillment === 'self_delivery') {
                            payload.alamat_pengantaran = this.alamatAntar.trim();
                            payload.no_hp_penerima = this.noHpPenerima.trim();
                        }

                        const csrf = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || '';
                        const res = await fetch('/api/v1/public/orders', {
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
                            this.errorMsg = json.message || 'Gagal mengirim pesanan.';
                            if (res.status === 422) {
                                this.priceMismatch = true;
                            }
                            this.submitting = false;
                            return;
                        }

                        const data = json.data;
                        localStorage.setItem(window.warungkuTokenKey(data.nomor_order), data.public_token);
                        if (this.noWa.trim()) {
                            localStorage.setItem(`warungku_wa_${data.nomor_order}`, this.noWa.trim());
                        }
                        window.warungkuClearCart(this.kodeQr);

                        const qs = `?token=${encodeURIComponent(data.public_token)}`;
                        if (this.metode === 'qris') {
                            window.location.href = `/m/${encodeURIComponent(this.kodeQr)}/bayar/${encodeURIComponent(data.nomor_order)}${qs}`;
                        } else {
                            window.location.href = `/m/${encodeURIComponent(this.kodeQr)}/status/${encodeURIComponent(data.nomor_order)}${qs}`;
                        }
                    } catch {
                        this.errorMsg = 'Koneksi terputus saat mengirim pesanan. Coba lagi.';
                        this.submitting = false;
                    }
                }
            };
        }
    </script>
</x-customer-layout>
