<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    private const TENANT_TABLES = [
        'users',
        'jam_operasional',
        'kategori_menu',
        'menu_items',
        'bahan_baku',
        'pemasok',
        'meja',
        'pelanggan',
        'kasir_shifts',
        'orders',
        'payments',
        'deliveries',
        'peringatan_margin',
        'rekomendasi_menu',
    ];

    public function up(): void
    {
        $defaultWarungId = DB::table('warung_settings')->orderBy('id')->value('id');

        foreach (self::TENANT_TABLES as $tableName) {
            if (! Schema::hasColumn($tableName, 'warung_id')) {
                Schema::table($tableName, function (Blueprint $table) {
                    $table->foreignId('warung_id')
                        ->nullable()
                        ->constrained('warung_settings', 'id')
                        ->cascadeOnDelete();
                    $table->index('warung_id');
                });
            }

            if ($defaultWarungId !== null) {
                DB::table($tableName)
                    ->whereNull('warung_id')
                    ->update(['warung_id' => $defaultWarungId]);
            }
        }

        // Ubah constraint unik global menjadi unik per warung
        Schema::table('jam_operasional', function (Blueprint $table) {
            $table->dropUnique(['hari']);
            $table->unique(['warung_id', 'hari'], 'jam_operasional_warung_hari_unique');
        });

        Schema::table('meja', function (Blueprint $table) {
            $table->dropUnique(['nomor_meja']);
            $table->unique(['warung_id', 'nomor_meja'], 'meja_warung_nomor_unique');
        });

        Schema::table('orders', function (Blueprint $table) {
            $table->dropUnique('orders_channel_external_ref_unique');
            $table->unique(
                ['warung_id', 'order_channel', 'external_order_ref'],
                'orders_warung_channel_ext_ref_unique'
            );
        });
    }

    public function down(): void
    {
        Schema::table('orders', function (Blueprint $table) {
            $table->dropUnique('orders_warung_channel_ext_ref_unique');
            $table->unique(['order_channel', 'external_order_ref'], 'orders_channel_external_ref_unique');
        });

        Schema::table('meja', function (Blueprint $table) {
            $table->dropUnique('meja_warung_nomor_unique');
            $table->unique('nomor_meja');
        });

        Schema::table('jam_operasional', function (Blueprint $table) {
            $table->dropUnique('jam_operasional_warung_hari_unique');
            $table->unique('hari');
        });

        foreach (array_reverse(self::TENANT_TABLES) as $tableName) {
            if (Schema::hasColumn($tableName, 'warung_id')) {
                Schema::table($tableName, function (Blueprint $table) {
                    $table->dropConstrainedForeignId('warung_id');
                });
            }
        }
    }
};
