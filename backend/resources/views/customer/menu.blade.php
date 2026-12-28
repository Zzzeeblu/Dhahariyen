<x-customer-layout :title="'Menu — ' . $warung->nama_warung">
    <div
        x-data="menuPage({
            kodeQr: @js($meja->kode_qr),
            menus: @js($menus),
            menerimaAntar: @js((bool) $warung->menerima_antar),
            biayaAntarFlat: @js((float) $warung->biaya_antar_flat),
            isDeliveryQr: @js((bool) ($isDeliveryQr ?? false)),
            keranjangUrl: @js(route('customer.keranjang', ['kode_qr' => $meja->kode_qr]))
        })"
        x-init="init()"
        class="flex-1 flex flex-col"
    >
        <!-- Header Warung & Meja -->
        <header class="sticky top-0 z-30 bg-light-surface-container-lowest border-b border-light-outline-variant px-4 py-3 flex items-center justify-between gap-2">
            <div class="flex items-center gap-2.5 min-w-0">
                <div class="w-10 h-10 rounded-xl bg-light-primary text-light-on-primary flex items-center justify-center font-bold shrink-0" aria-hidden="true">
                    D
                </div>
                <div class="min-w-0">
                    <p class="text-xs font-semibold text-light-primary truncate">{{ $meja->nomor_meja }}</p>
                    <h1 class="text-base font-bold text-light-on-surface truncate">{{ $warung->nama_warung }}</h1>
                </div>
            </div>
            <span class="px-3 py-1 rounded-full bg-status-ready-bg text-status-ready-text text-xs font-semibold shrink-0">
                Buka
            </span>
        </header>

        <!-- Banner Offline -->
        <div x-show="offline" x-cloak role="alert" class="bg-status-cancel-bg text-status-cancel-text px-4 py-2 text-xs font-semibold flex items-center justify-between">
            <span>Koneksi terputus. Periksa internet Anda.</span>
            <button type="button" @click="window.location.reload()" class="underline min-h-[32px] px-2">Coba lagi</button>
        </div>

        <main class="flex-1 px-4 pt-4 pb-28 flex flex-col gap-4">
            <!-- Pilihan Layanan -->
            @if(!empty($isDeliveryQr))
                <section aria-label="Layanan pengantaran" class="rounded-2xl bg-light-secondary-container/40 border border-light-primary/30 p-3 flex items-center justify-between gap-2">
                    <div>
                        <p class="text-xs font-bold text-light-primary">QR Khusus Pesan Antar</p>
                        <p class="text-xs text-light-on-surface-variant">Pesanan akan diantar ke alamat Anda (Ongkir Rp {{ number_format((float) $warung->biaya_antar_flat, 0, ',', '.') }})</p>
                    </div>
                </section>
            @else
                <section aria-label="Pilihan layanan" class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-3">
                    <p class="text-xs font-semibold text-light-on-surface-variant mb-2">Pilih Layanan</p>
                    <div class="grid grid-cols-2 gap-2">
                        <button type="button"
                            @click="setFulfillment('dine_in')"
                            :aria-pressed="fulfillment === 'dine_in'"
                            :class="fulfillment === 'dine_in' ? 'bg-light-primary text-light-on-primary border-light-primary' : 'bg-light-surface-container-low text-light-on-surface border-light-outline-variant'"
                            class="min-h-[44px] px-2 rounded-xl border text-xs font-semibold transition">
                            Makan di tempat
                        </button>
                        <button type="button"
                            @click="setFulfillment('takeaway')"
                            :aria-pressed="fulfillment === 'takeaway'"
                            :class="fulfillment === 'takeaway' ? 'bg-light-primary text-light-on-primary border-light-primary' : 'bg-light-surface-container-low text-light-on-surface border-light-outline-variant'"
                            class="min-h-[44px] px-2 rounded-xl border text-xs font-semibold transition">
                            Bungkus
                        </button>
                    </div>
                </section>
            @endif

            <!-- Filter Kategori -->
            <nav aria-label="Kategori menu" class="flex items-center gap-2 overflow-x-auto pb-1">
                <button type="button"
                    @click="selectedKategori = null"
                    :aria-pressed="selectedKategori === null"
                    :class="selectedKategori === null ? 'bg-light-primary text-light-on-primary border-light-primary' : 'bg-light-surface-container-lowest text-light-on-surface border-light-outline-variant'"
                    class="min-h-[44px] px-4 rounded-full border text-sm font-semibold shrink-0">
                    Semua
                </button>
                @foreach($kategoris as $kat)
                    <button type="button"
                        @click="selectedKategori = {{ $kat->kategori_id }}"
                        :aria-pressed="selectedKategori === {{ $kat->kategori_id }}"
                        :class="selectedKategori === {{ $kat->kategori_id }} ? 'bg-light-primary text-light-on-primary border-light-primary' : 'bg-light-surface-container-lowest text-light-on-surface border-light-outline-variant'"
                        class="min-h-[44px] px-4 rounded-full border text-sm font-semibold shrink-0">
                        {{ $kat->nama_kategori }}
                    </button>
                @endforeach
            </nav>

            <!-- Semua Menu Habis -->
            @if($allSoldOut)
                <section class="rounded-2xl bg-status-process-bg text-status-process-text p-5 text-center">
                    <p class="font-bold text-base">Semua Menu Sedang Habis</p>
                    <p class="text-sm mt-1">Mohon maaf, seluruh menu habis untuk sementara. Silakan tanyakan ketersediaan ke kasir.</p>
                </section>
            @endif

            <!-- Daftar Kartu Menu (SSR untuk LCP cepat + filter Alpine instan) -->
            <section aria-label="Daftar menu" class="flex flex-col gap-3">
                @foreach($menus as $menu)
                    @php $avail = (bool) $menu['is_tersedia']; @endphp
                    <article
                        x-show="selectedKategori === null || selectedKategori === {{ $menu['kategori_id'] }}"
                        class="rounded-2xl border border-light-outline-variant p-3.5 shadow-xs flex gap-3 items-start {{ $avail ? 'bg-light-surface-container-lowest' : 'bg-light-surface-container-low' }}"
                    >
                        <div class="w-20 h-20 rounded-xl bg-light-surface-container-low border border-light-outline-variant/60 overflow-hidden shrink-0 flex items-center justify-center {{ $avail ? '' : 'opacity-60' }}">
                            @if(!empty($menu['gambar_url']))
                                <img src="{{ $menu['gambar_url'] }}" alt="{{ $menu['nama_menu'] }}" loading="lazy" width="80" height="80" class="w-full h-full object-cover">
                            @else
                                <svg class="w-8 h-8 text-light-primary/60" fill="none" viewBox="0 0 24 24" stroke="currentColor" aria-hidden="true">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M4 6h16M4 12h16M7 18h10"/>
                                </svg>
                            @endif
                        </div>

                        <div class="flex-1 min-w-0">
                            <div class="flex items-start justify-between gap-2">
                                <h2 class="text-base font-bold text-light-on-surface leading-snug">{{ $menu['nama_menu'] }}</h2>
                                @if(!$avail)
                                    <span class="px-2 py-0.5 rounded-full bg-status-cancel-bg text-status-cancel-text text-xs font-semibold shrink-0">Habis</span>
                                @endif
                            </div>
                            @if(!empty($menu['deskripsi']))
                                <p class="text-xs text-light-on-surface-variant mt-0.5 line-clamp-2">{{ $menu['deskripsi'] }}</p>
                            @endif
                            <p class="text-base font-bold mt-1.5 tabular-nums {{ $avail ? 'text-light-primary' : 'text-light-on-surface-variant' }}">
                                Rp {{ number_format($menu['harga_dasar'], 0, ',', '.') }}
                            </p>

                            <div class="mt-2.5 flex items-center justify-between gap-2">
                                @if(count($menu['varians']) > 0)
                                    <span class="text-xs text-light-on-surface-variant">{{ count($menu['varians']) }} pilihan varian</span>
                                @else
                                    <span></span>
                                @endif

                                <div class="flex items-center gap-2">
                                    @if(!$avail)
                                        <button type="button" disabled class="min-h-[44px] px-4 rounded-xl bg-light-surface-container text-light-on-surface-variant text-xs font-semibold cursor-not-allowed">
                                            Habis
                                        </button>
                                    @else
                                        <button type="button"
                                            x-show="menuQty({{ $menu['menu_id'] }}) === 0"
                                            data-testid="add-menu-{{ $menu['menu_id'] }}"
                                            @click="handleAddClickById({{ $menu['menu_id'] }})"
                                            class="min-h-[44px] px-4 rounded-xl bg-light-primary text-light-on-primary text-sm font-semibold hover:bg-light-primary-container">
                                            + Tambah
                                        </button>
                                        <div x-show="menuQty({{ $menu['menu_id'] }}) > 0" x-cloak class="inline-flex items-center gap-1.5 bg-light-surface-container-low rounded-xl p-1 border border-light-outline-variant">
                                            <button type="button"
                                                aria-label="Kurangi jumlah {{ $menu['nama_menu'] }}"
                                                @click="decrementMenuById({{ $menu['menu_id'] }})"
                                                class="w-9 h-9 rounded-lg bg-light-surface-container-lowest text-light-on-surface font-bold text-lg">
                                                −
                                            </button>
                                            <span class="min-w-[24px] text-center text-sm font-bold tabular-nums" x-text="menuQty({{ $menu['menu_id'] }})"></span>
                                            <button type="button"
                                                aria-label="Tambah jumlah {{ $menu['nama_menu'] }}"
                                                @click="handleAddClickById({{ $menu['menu_id'] }})"
                                                class="w-9 h-9 rounded-lg bg-light-primary text-light-on-primary font-bold text-lg">
                                                +
                                            </button>
                                        </div>
                                    @endif
                                </div>
                            </div>
                        </div>
                    </article>
                @endforeach
            </section>
        </main>

        <!-- Bottom Sheet Pilih Varian -->
        <div x-show="variantModalMenu !== null" x-cloak class="fixed inset-0 z-50 flex items-end justify-center bg-black/50" role="dialog" aria-modal="true" aria-label="Pilih varian menu">
            <div class="w-full max-w-[430px] rounded-t-2xl bg-light-surface-container-lowest p-5 shadow-xl">
                <div class="flex items-center justify-between gap-2 pb-3 border-b border-light-outline-variant">
                    <div>
                        <h3 class="text-lg font-bold text-light-on-surface" x-text="variantModalMenu?.nama_menu"></h3>
                        <p class="text-xs text-light-on-surface-variant">Pilih varian sebelum ditambahkan ke keranjang</p>
                    </div>
                    <button type="button" @click="variantModalMenu = null" aria-label="Tutup pilihan varian" class="min-w-[44px] min-h-[44px] rounded-full bg-light-surface-container-low font-bold">✕</button>
                </div>
                <div class="py-3 flex flex-col gap-2 max-h-[50vh] overflow-y-auto">
                    <template x-for="v in (variantModalMenu?.varians || [])" :key="v.varian_id">
                        <button type="button"
                            :disabled="!v.is_tersedia"
                            @click="selectedVarianId = v.varian_id"
                            :class="selectedVarianId === v.varian_id ? 'border-light-primary bg-light-secondary-container/40' : 'border-light-outline-variant bg-light-surface-container-lowest'"
                            class="min-h-[48px] px-4 py-2.5 rounded-xl border flex items-center justify-between text-left">
                            <span class="font-semibold text-sm text-light-on-surface" x-text="v.nama_varian + (v.is_tersedia ? '' : ' (Habis)')"></span>
                            <span class="text-sm font-bold text-light-primary tabular-nums" x-text="v.tambahan_harga > 0 ? '+' + formatRp(v.tambahan_harga) : 'Gratis'"></span>
                        </button>
                    </template>
                </div>
                <button type="button"
                    data-testid="confirm-varian"
                    @click="confirmVariant()"
                    class="mt-2 w-full min-h-[48px] rounded-xl bg-light-primary text-light-on-primary font-semibold text-base hover:bg-light-primary-container">
                    Tambahkan ke Pesanan
                </button>
            </div>
        </div>

        <!-- Bar Bawah Lihat Pesanan -->
        <footer x-show="totalQty > 0" x-cloak class="fixed bottom-0 inset-x-0 z-40 flex justify-center pointer-events-none">
            <div class="w-full max-w-[430px] p-4 pointer-events-auto">
                <a :href="keranjangUrl"
                    data-testid="btn-lihat-pesanan"
                    class="w-full min-h-[52px] px-5 rounded-2xl bg-light-primary text-light-on-primary shadow-lg flex items-center justify-between font-semibold hover:bg-light-primary-container">
                    <span x-text="`Lihat Pesanan (${totalQty})`"></span>
                    <span class="font-bold tabular-nums" x-text="formatRp(totalHarga)"></span>
                </a>
            </div>
        </footer>
    </div>

    <script>
        function menuPage(cfg) {
            return {
                kodeQr: cfg.kodeQr,
                menus: cfg.menus,
                menerimaAntar: cfg.menerimaAntar,
                biayaAntarFlat: cfg.biayaAntarFlat,
                isDeliveryQr: cfg.isDeliveryQr,
                keranjangUrl: cfg.keranjangUrl,
                selectedKategori: null,
                fulfillment: cfg.isDeliveryQr ? 'self_delivery' : 'dine_in',
                cart: [],
                variantModalMenu: null,
                selectedVarianId: null,
                offline: !navigator.onLine,

                init() {
                    this.cart = window.warungkuReadCart(this.kodeQr);
                    if (this.isDeliveryQr) {
                        this.setFulfillment('self_delivery');
                    } else {
                        const savedFul = localStorage.getItem(window.warungkuFulfillmentKey(this.kodeQr));
                        if (savedFul === 'dine_in' || savedFul === 'takeaway') {
                            this.fulfillment = savedFul;
                        }
                    }
                    window.addEventListener('online', () => { this.offline = false; });
                    window.addEventListener('offline', () => { this.offline = true; });
                },
                formatRp(v) { return window.warungkuFormatRp(v); },
                setFulfillment(val) {
                    this.fulfillment = val;
                    localStorage.setItem(window.warungkuFulfillmentKey(this.kodeQr), val);
                },
                get filteredMenus() {
                    if (!this.selectedKategori) return this.menus;
                    return this.menus.filter(m => m.kategori_id === this.selectedKategori);
                },
                menuQty(menuId) {
                    return this.cart.filter(i => i.menu_id === menuId).reduce((s, i) => s + i.qty, 0);
                },
                get totalQty() {
                    return this.cart.reduce((s, i) => s + i.qty, 0);
                },
                get totalHarga() {
                    return this.cart.reduce((s, i) => s + (i.harga_satuan * i.qty), 0);
                },
                handleAddClickById(menuId) {
                    const menu = this.menus.find(m => m.menu_id === menuId);
                    if (menu) this.handleAddClick(menu);
                },
                decrementMenuById(menuId) {
                    const menu = this.menus.find(m => m.menu_id === menuId);
                    if (menu) this.decrementMenu(menu);
                },
                handleAddClick(menu) {
                    const availableVars = (menu.varians || []).filter(v => v.is_tersedia);
                    if (availableVars.length > 0) {
                        this.variantModalMenu = menu;
                        this.selectedVarianId = availableVars[0].varian_id;
                        return;
                    }
                    this.addItemToCart(menu, null);
                },
                confirmVariant() {
                    if (!this.variantModalMenu) return;
                    const varian = (this.variantModalMenu.varians || []).find(v => v.varian_id === this.selectedVarianId) || null;
                    this.addItemToCart(this.variantModalMenu, varian);
                    this.variantModalMenu = null;
                },
                addItemToCart(menu, varian) {
                    const varianId = varian ? varian.varian_id : null;
                    const hargaSatuan = Number(menu.harga_dasar) + Number(varian ? varian.tambahan_harga : 0);
                    const existing = this.cart.find(i => i.menu_id === menu.menu_id && i.varian_id === varianId);
                    if (existing) {
                        existing.qty += 1;
                    } else {
                        this.cart.push({
                            menu_id: menu.menu_id,
                            nama_menu: menu.nama_menu,
                            varian_id: varianId,
                            nama_varian: varian ? varian.nama_varian : null,
                            harga_satuan: hargaSatuan,
                            qty: 1,
                            catatan_item: ''
                        });
                    }
                    window.warungkuSaveCart(this.kodeQr, this.cart);
                },
                decrementMenu(menu) {
                    const idx = this.cart.findIndex(i => i.menu_id === menu.menu_id);
                    if (idx === -1) return;
                    if (this.cart[idx].qty > 1) {
                        this.cart[idx].qty -= 1;
                    } else {
                        this.cart.splice(idx, 1);
                    }
                    window.warungkuSaveCart(this.kodeQr, this.cart);
                }
            };
        }
    </script>
</x-customer-layout>
