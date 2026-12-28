<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('warung_settings', function (Blueprint $table) {
            // Ubah ke text agar QRIS bisa disimpan sebagai data URI permanen (tidak hilang di container Vercel)
            $table->text('qris_image_url')->nullable()->change();
            $table->text('qris_pengantaran_image_url')->nullable();
        });

        Schema::table('payments', function (Blueprint $table) {
            $table->text('bukti_pembayaran_url')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('payments', function (Blueprint $table) {
            $table->dropColumn('bukti_pembayaran_url');
        });

        Schema::table('warung_settings', function (Blueprint $table) {
            $table->dropColumn('qris_pengantaran_image_url');
            $table->string('qris_image_url', 500)->nullable()->change();
        });
    }
};
