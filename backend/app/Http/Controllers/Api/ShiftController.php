<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\KasirShift;
use App\Models\Payment;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;

class ShiftController extends Controller
{
    public function current(Request $request): JsonResponse
    {
        Gate::authorize('viewAny', KasirShift::class);

        $shift = KasirShift::query()
            ->where('user_id', $request->user()->user_id)
            ->where('status_shift', 'open')
            ->with('user:user_id,nama,username,role,no_hp,is_active')
            ->latest('shift_id')
            ->first();

        if (! $shift) {
            return response()->json(['data' => null]);
        }

        $tunaiPaid = (float) Payment::query()
            ->where('shift_id', $shift->shift_id)
            ->where('metode_pembayaran', 'tunai')
            ->where('status_pembayaran', 'paid')
            ->sum('jumlah_tagihan');

        $payload = $shift->toArray();
        $payload['total_tunai_paid'] = round($tunaiPaid, 2);
        $payload['kas_akhir_sistem_sementara'] = round((float) $shift->kas_awal + $tunaiPaid, 2);

        return response()->json(['data' => $payload]);
    }

    public function open(Request $request): JsonResponse
    {
        Gate::authorize('open', KasirShift::class);

        $existing = KasirShift::query()
            ->where('user_id', $request->user()->user_id)
            ->where('status_shift', 'open')
            ->exists();

        if ($existing) {
            return response()->json([
                'message' => 'Anda masih memiliki shift yang sedang terbuka.',
                'errors' => ['shift' => ['Tutup shift aktif terlebih dahulu sebelum membuka shift baru.']],
            ], 422);
        }

        $data = $request->validate([
            'kas_awal' => ['required', 'numeric', 'min:0'],
            'catatan' => ['nullable', 'string', 'max:500'],
        ]);

        $shift = KasirShift::query()->create([
            'user_id' => $request->user()->user_id,
            'waktu_buka' => now(),
            'kas_awal' => round((float) $data['kas_awal'], 2),
            'status_shift' => 'open',
            'catatan' => $data['catatan'] ?? null,
        ]);

        return response()->json(['data' => $shift->load('user:user_id,nama,username,role,no_hp,is_active')], 201);
    }

    public function close(Request $request, KasirShift $shift): JsonResponse
    {
        Gate::authorize('close', $shift);

        if ($shift->status_shift === 'closed') {
            return response()->json([
                'message' => 'Shift ini sudah ditutup.',
                'errors' => ['shift' => ['Shift berstatus closed.']],
            ], 422);
        }

        $data = $request->validate([
            'kas_akhir_aktual' => ['required', 'numeric', 'min:0'],
            'catatan' => ['nullable', 'string', 'max:500'],
        ]);

        $tunaiPaid = (float) Payment::query()
            ->where('shift_id', $shift->shift_id)
            ->where('metode_pembayaran', 'tunai')
            ->where('status_pembayaran', 'paid')
            ->sum('jumlah_tagihan');

        $kasAkhirSistem = round((float) $shift->kas_awal + $tunaiPaid, 2);
        $kasAkhirAktual = round((float) $data['kas_akhir_aktual'], 2);
        $selisihKas = round($kasAkhirAktual - $kasAkhirSistem, 2);

        $shift->update([
            'waktu_tutup' => now(),
            'kas_akhir_sistem' => $kasAkhirSistem,
            'kas_akhir_aktual' => $kasAkhirAktual,
            'selisih_kas' => $selisihKas,
            'status_shift' => 'closed',
            'catatan' => $data['catatan'] ?? $shift->catatan,
        ]);

        return response()->json(['data' => $shift->fresh('user:user_id,nama,username,role,no_hp,is_active')]);
    }
}
