<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('bahan_baku', function (Blueprint $table) {
            $table->id('bahan_id');
            $table->string('nama_bahan', 150);
            $table->enum('satuan_dasar', ['gram', 'ml', 'pcs']);
            $table->decimal('harga_per_satuan_dasar', 14, 4)->default(0);
            $table->unsignedInteger('ambang_kenaikan_persen')->default(10);
            $table->boolean('is_komoditas_utama')->default(false);
        });

        Schema::create('resep_menu', function (Blueprint $table) {
            $table->id('resep_id');
            $table->foreignId('menu_id')
                ->constrained('menu_items', 'menu_id')
                ->cascadeOnDelete();
            $table->foreignId('varian_id')
                ->nullable()
                ->constrained('menu_varian', 'varian_id')
                ->cascadeOnDelete();
            $table->foreignId('bahan_id')
                ->constrained('bahan_baku', 'bahan_id')
                ->restrictOnDelete();
            $table->decimal('takaran_porsi', 12, 4);
        });

        Schema::create('pemasok', function (Blueprint $table) {
            $table->id('pemasok_id');
            $table->string('nama_pemasok', 150);
            $table->string('no_telepon', 30)->nullable();
            $table->text('alamat')->nullable();
            $table->text('catatan')->nullable();
        });

        Schema::create('riwayat_harga_bahan', function (Blueprint $table) {
            $table->id('price_log_id');
            $table->foreignId('bahan_id')
                ->constrained('bahan_baku', 'bahan_id')
                ->cascadeOnDelete();
            $table->foreignId('pemasok_id')
                ->nullable()
                ->constrained('pemasok', 'pemasok_id')
                ->nullOnDelete();
            $table->foreignId('recorded_by_user_id')
                ->nullable()
                ->constrained('users', 'user_id')
                ->nullOnDelete();
            $table->enum('sumber_harga', ['belanja_internal', 'referensi_pasar']);
            $table->date('tanggal_catat');
            $table->decimal('harga_per_satuan_dasar', 14, 4);
            $table->decimal('qty_beli', 12, 3)->nullable();
            $table->decimal('total_belanja', 14, 2)->nullable();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('riwayat_harga_bahan');
        Schema::dropIfExists('pemasok');
        Schema::dropIfExists('resep_menu');
        Schema::dropIfExists('bahan_baku');
    }
};
