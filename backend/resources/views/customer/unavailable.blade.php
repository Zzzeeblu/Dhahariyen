<x-customer-layout :title="$title . ' — Dhahariyen'">
    <header class="bg-light-surface-container-lowest border-b border-light-outline-variant px-4 py-3 flex items-center gap-3">
        <div class="w-10 h-10 rounded-xl bg-light-primary text-light-on-primary flex items-center justify-center font-bold">
            W
        </div>
        <div>
            <p class="text-xs font-semibold text-light-primary">Dhahariyen</p>
            <h1 class="text-base font-bold text-light-on-surface">{{ $warung?->nama_warung ?? 'Dhahariyen' }}</h1>
        </div>
    </header>

    <main class="flex-1 p-5 flex flex-col justify-center gap-5">
        <section class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-6 text-center shadow-sm">
            <div class="mx-auto mb-4 w-14 h-14 rounded-full bg-status-cancel-bg text-status-cancel-text flex items-center justify-center text-2xl font-bold" aria-hidden="true">
                !
            </div>
            <h2 class="text-xl font-bold text-light-on-surface">{{ $title }}</h2>
            <p class="mt-2 text-sm text-light-on-surface-variant leading-relaxed">{{ $message }}</p>
        </section>

        @if($reason === 'warung_tutup' && $jadwal && $jadwal->isNotEmpty())
            <section class="rounded-2xl bg-light-surface-container-lowest border border-light-outline-variant p-5 shadow-sm" aria-label="Jadwal Jam Operasional">
                <h3 class="text-base font-bold text-light-on-surface mb-3">Jadwal Jam Buka</h3>
                <ul class="divide-y divide-light-outline-variant/60 text-sm">
                    @foreach($jadwal as $j)
                        <li class="py-2 flex items-center justify-between">
                            <span class="font-medium text-light-on-surface">{{ $hariLabels[$j->hari] ?? ('Hari ' . $j->hari) }}</span>
                            @if($j->is_libur)
                                <span class="px-2.5 py-0.5 rounded-full bg-status-cancel-bg text-status-cancel-text text-xs font-semibold">Libur</span>
                            @else
                                <span class="font-semibold text-light-primary tabular-nums">
                                    {{ substr($j->jam_buka, 0, 5) }} - {{ substr($j->jam_tutup, 0, 5) }} WIB
                                </span>
                            @endif
                        </li>
                    @endforeach
                </ul>
            </section>
        @endif
    </main>
</x-customer-layout>
