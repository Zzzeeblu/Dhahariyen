<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('meja', function (Blueprint $table) {
            $table->id('meja_id');
            $table->string('nomor_meja', 30)->unique();
            $table->string('kode_qr', 64)->unique();
            $table->unsignedInteger('kapasitas')->default(4);
            $table->enum('status_meja', ['tersedia', 'terisi', 'nonaktif'])->default('tersedia');
        });

        Schema::create('pelanggan', function (Blueprint $table) {
            $table->id('pelanggan_id');
            $table->string('nama_pelanggan', 150);
            $table->text('no_telepon')->nullable(); // Disimpan terenkripsi via cast encrypted
            $table->text('alamat_utama')->nullable(); // Disimpan terenkripsi via cast encrypted
            $table->timestamp('created_at')->useCurrent();
        });

        Schema::create('kasir_shifts', function (Blueprint $table) {
            $table->id('shift_id');
            $table->foreignId('user_id')
                ->constrained('users', 'user_id')
                ->restrictOnDelete();
            $table->dateTime('waktu_buka');
            $table->dateTime('waktu_tutup')->nullable();
            $table->decimal('kas_awal', 14, 2)->default(0);
            $table->decimal('kas_akhir_sistem', 14, 2)->nullable();
            $table->decimal('kas_akhir_aktual', 14, 2)->nullable();
            $table->decimal('selisih_kas', 14, 2)->nullable();
            $table->enum('status_shift', ['open', 'closed'])->default('open');
            $table->text('catatan')->nullable();
        });

        Schema::create('orders', function (Blueprint $table) {
            $table->id('order_id');
            $table->string('nomor_order', 30)->unique();
            $table->string('client_order_uuid', 64)->unique();
            $table->string('external_order_ref', 100)->nullable();
            $table->enum('order_channel', [
                'qr_meja',
                'kasir_pos',
                'whatsapp',
                'telepon',
                'gofood',
                'grabfood',
                'shopeefood',
            ]);
            $table->enum('fulfillment_method', [
                'dine_in',
                'takeaway',
                'self_delivery',
                'platform_delivery',
            ]);
            $table->enum('order_status', [
                'pending',
                'accepted',
                'preparing',
                'ready',
                'completed',
                'cancelled',
            ])->default('pending')->index();
            $table->foreignId('meja_id')
                ->nullable()
                ->constrained('meja', 'meja_id')
                ->nullOnDelete();
            $table->foreignId('pelanggan_id')
                ->nullable()
                ->constrained('pelanggan', 'pelanggan_id')
                ->nullOnDelete();
            $table->foreignId('kasir_user_id')
                ->nullable()
                ->constrained('users', 'user_id')
                ->nullOnDelete();
            $table->dateTime('waktu_pesan')->index();
            $table->dateTime('waktu_selesai_dapur')->nullable();
            $table->decimal('gross_amount', 14, 2)->default(0);
            $table->decimal('diskon_amount', 14, 2)->default(0);
            $table->decimal('platform_fee', 14, 2)->default(0);
            $table->decimal('payout_amount', 14, 2)->default(0);
            $table->text('catatan_umum')->nullable();
            // EXTENSION: token acak 32 karakter agar pelanggan tanpa login dapat melihat status & nota pesanan
            $table->string('public_token', 32)->unique();

            $table->unique(['order_channel', 'external_order_ref'], 'orders_channel_external_ref_unique');
        });

        Schema::create('order_items', function (Blueprint $table) {
            $table->id('order_item_id');
            $table->foreignId('order_id')
                ->constrained('orders', 'order_id')
                ->cascadeOnDelete();
            $table->foreignId('menu_id')
                ->constrained('menu_items', 'menu_id')
                ->restrictOnDelete();
            $table->foreignId('varian_id')
                ->nullable()
                ->constrained('menu_varian', 'varian_id')
                ->nullOnDelete();
            $table->unsignedInteger('qty');
            $table->decimal('harga_satuan', 12, 2);
            $table->decimal('hpp_satuan', 12, 2)->default(0);
            $table->decimal('subtotal', 14, 2);
            $table->text('catatan_item')->nullable();
        });

        Schema::create('payments', function (Blueprint $table) {
            $table->id('payment_id');
            $table->foreignId('order_id')
                ->constrained('orders', 'order_id')
                ->cascadeOnDelete();
            $table->foreignId('shift_id')
                ->nullable()
                ->constrained('kasir_shifts', 'shift_id')
                ->nullOnDelete();
            $table->foreignId('verified_by_user_id')
                ->nullable()
                ->constrained('users', 'user_id')
                ->nullOnDelete();
            $table->enum('metode_pembayaran', ['tunai', 'qris', 'transfer', 'saldo_platform']);
            $table->decimal('jumlah_tagihan', 14, 2);
            $table->decimal('uang_diterima', 14, 2)->nullable();
            $table->decimal('uang_kembalian', 14, 2)->nullable();
            $table->string('referensi_pembayaran', 120)->nullable();
            $table->enum('status_pembayaran', ['unpaid', 'paid', 'refunded', 'settled'])->default('unpaid');
            $table->dateTime('waktu_bayar')->nullable();
            // EXTENSION: waktu pelanggan mengklaim sudah membayar QRIS untuk antrean verifikasi kasir
            $table->dateTime('klaim_bayar_at')->nullable();
        });

        Schema::create('deliveries', function (Blueprint $table) {
            $table->id('delivery_id');
            $table->foreignId('order_id')
                ->unique()
                ->constrained('orders', 'order_id')
                ->cascadeOnDelete();
            $table->foreignId('kurir_user_id')
                ->nullable()
                ->constrained('users', 'user_id')
                ->nullOnDelete();
            $table->string('nama_kurir_eksternal', 120)->nullable();
            $table->text('alamat_pengantaran'); // Disimpan terenkripsi via cast encrypted
            $table->text('no_hp_penerima'); // Disimpan terenkripsi via cast encrypted
            $table->decimal('biaya_antar', 12, 2)->default(0);
            $table->enum('delivery_status', [
                'waiting_courier',
                'assigned',
                'picked_up',
                'on_the_way',
                'delivered',
                'failed',
            ])->default('waiting_courier');
            $table->dateTime('waktu_ditugaskan')->nullable();
            $table->dateTime('waktu_terkirim')->nullable();
            $table->text('catatan_pengantaran')->nullable();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('deliveries');
        Schema::dropIfExists('payments');
        Schema::dropIfExists('order_items');
        Schema::dropIfExists('orders');
        Schema::dropIfExists('kasir_shifts');
        Schema::dropIfExists('pelanggan');
        Schema::dropIfExists('meja');
    }
};
