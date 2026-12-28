<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('peringatan_margin', function (Blueprint $table) {
            $table->id('alert_id');
            $table->foreignId('bahan_id')
                ->constrained('bahan_baku', 'bahan_id')
                ->cascadeOnDelete();
            $table->foreignId('menu_id')
                ->constrained('menu_items', 'menu_id')
                ->cascadeOnDelete();
            $table->decimal('persentase_kenaikan', 8, 2);
            $table->decimal('hpp_lama', 12, 2);
            $table->decimal('hpp_simulasi_baru', 12, 2);
            $table->decimal('margin_lama', 8, 2);
            $table->decimal('margin_simulasi_baru', 8, 2);
            $table->text('rekomendasi_tindakan');
            $table->enum('status_alert', ['unread', 'acknowledged', 'resolved'])->default('unread');
            $table->timestamp('created_at')->useCurrent();
        });

        Schema::create('rekomendasi_menu', function (Blueprint $table) {
            $table->id('rekomendasi_id');
            $table->foreignId('menu_utama_id')
                ->constrained('menu_items', 'menu_id')
                ->cascadeOnDelete();
            $table->foreignId('menu_pasangan_id')
                ->nullable()
                ->constrained('menu_items', 'menu_id')
                ->nullOnDelete();
            $table->date('periode_mulai');
            $table->date('periode_selesai');
            $table->enum('jenis_rekomendasi', [
                'bundling',
                'waktu_promosi',
                'varian_baru',
                'evaluasi_kurang_laku',
            ]);
            $table->string('jam_puncak', 50)->nullable();
            $table->decimal('skor_kepercayaan', 5, 4)->nullable();
            $table->text('deskripsi_rekomendasi');
            $table->enum('status', ['baru', 'diterapkan', 'diabaikan'])->default('baru');
            $table->timestamp('created_at')->useCurrent();
        });

        // EXTENSION: Profil tunggal warung (satu instalasi = satu warung)
        Schema::create('warung_settings', function (Blueprint $table) {
            $table->id();
            $table->string('nama_warung', 150);
            $table->string('nama_pemilik', 120);
            $table->text('alamat')->nullable();
            $table->string('no_hp', 30);
            $table->boolean('is_open')->default(true);
            $table->string('qris_image_url', 500)->nullable();
            $table->boolean('menerima_antar')->default(true);
            $table->decimal('biaya_antar_flat', 12, 2)->default(5000);
            $table->timestamps();
        });

        // EXTENSION: Jadwal jam operasional harian warung (1=Senin sampai 7=Minggu)
        Schema::create('jam_operasional', function (Blueprint $table) {
            $table->id();
            $table->unsignedTinyInteger('hari')->unique();
            $table->time('jam_buka')->default('08:00:00');
            $table->time('jam_tutup')->default('21:00:00');
            $table->boolean('is_libur')->default(false);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('jam_operasional');
        Schema::dropIfExists('warung_settings');
        Schema::dropIfExists('rekomendasi_menu');
        Schema::dropIfExists('peringatan_margin');
    }
};
