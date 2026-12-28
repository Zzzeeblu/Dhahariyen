<?php

use App\Http\Controllers\Web\CustomerQrController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return redirect()->route('customer.menu', ['kode_qr' => 'MEJA-01']);
});

Route::prefix('m/{kode_qr}')->middleware('throttle:public-api')->group(function () {
    Route::get('/', [CustomerQrController::class, 'menu'])->name('customer.menu');
    Route::get('/keranjang', [CustomerQrController::class, 'keranjang'])->name('customer.keranjang');
    Route::get('/bayar/{nomor}', [CustomerQrController::class, 'bayarQris'])->name('customer.bayar');
    Route::get('/status/{nomor}', [CustomerQrController::class, 'status'])->name('customer.status');
    Route::get('/nota/{nomor}', [CustomerQrController::class, 'nota'])->name('customer.nota');
    Route::get('/nota/{nomor}/pdf', [CustomerQrController::class, 'notaPdf'])->name('customer.nota.pdf');
});
