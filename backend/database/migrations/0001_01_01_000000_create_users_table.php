<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('users', function (Blueprint $table) {
            $table->id('user_id');
            $table->string('nama', 120);
            $table->string('username', 80)->unique();
            $table->string('password_hash', 255);
            $table->enum('role', ['owner', 'kasir', 'dapur', 'kurir'])->default('kasir');
            $table->string('no_hp', 30)->index();
            $table->boolean('is_active')->default(true);
            $table->timestamp('created_at')->useCurrent();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('users');
    }
};
