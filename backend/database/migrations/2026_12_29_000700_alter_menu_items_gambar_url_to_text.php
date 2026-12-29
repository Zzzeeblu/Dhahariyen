<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('menu_items', function (Blueprint $table) {
            // Simpan foto menu sebagai data URI permanen agar tidak hilang di filesystem sementara Vercel
            $table->text('gambar_url')->nullable()->change();
        });
    }

    public function down(): void
    {
        Schema::table('menu_items', function (Blueprint $table) {
            $table->string('gambar_url', 500)->nullable()->change();
        });
    }
};
