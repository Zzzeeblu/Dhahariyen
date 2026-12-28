<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('kategori_menu', function (Blueprint $table) {
            $table->id('kategori_id');
            $table->string('nama_kategori', 100);
            $table->text('deskripsi')->nullable();
        });

        Schema::create('menu_items', function (Blueprint $table) {
            $table->id('menu_id');
            $table->foreignId('kategori_id')
                ->constrained('kategori_menu', 'kategori_id')
                ->cascadeOnUpdate()
                ->restrictOnDelete();
            $table->string('nama_menu', 150);
            $table->text('deskripsi')->nullable();
            $table->decimal('harga_dasar', 12, 2)->default(0);
            $table->decimal('hpp_estimasi', 12, 2)->default(0);
            $table->boolean('is_bundling')->default(false);
            $table->boolean('is_tersedia')->default(true);
            $table->string('gambar_url', 500)->nullable();
            $table->timestamp('updated_at')->useCurrent()->useCurrentOnUpdate();
        });

        Schema::create('menu_varian', function (Blueprint $table) {
            $table->id('varian_id');
            $table->foreignId('menu_id')
                ->constrained('menu_items', 'menu_id')
                ->cascadeOnDelete();
            $table->string('nama_varian', 100);
            $table->decimal('tambahan_harga', 12, 2)->default(0);
            $table->boolean('is_tersedia')->default(true);
        });

        Schema::create('paket_bundling_items', function (Blueprint $table) {
            $table->id('bundle_item_id');
            $table->foreignId('bundle_menu_id')
                ->constrained('menu_items', 'menu_id')
                ->cascadeOnDelete();
            $table->foreignId('component_menu_id')
                ->constrained('menu_items', 'menu_id')
                ->cascadeOnDelete();
            $table->unsignedInteger('qty')->default(1);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('paket_bundling_items');
        Schema::dropIfExists('menu_varian');
        Schema::dropIfExists('menu_items');
        Schema::dropIfExists('kategori_menu');
    }
};
