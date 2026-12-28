<?php

use App\Http\Controllers\Api\AnalitikController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\BahanController;
use App\Http\Controllers\Api\DeliveryController;
use App\Http\Controllers\Api\KategoriController;
use App\Http\Controllers\Api\LaporanController;
use App\Http\Controllers\Api\MejaController;
use App\Http\Controllers\Api\MenuController;
use App\Http\Controllers\Api\OrderController;
use App\Http\Controllers\Api\PaymentController;
use App\Http\Controllers\Api\PemasokController;
use App\Http\Controllers\Api\PublicOrderController;
use App\Http\Controllers\Api\ShiftController;
use App\Http\Controllers\Api\UserController;
use App\Http\Controllers\Api\WarungController;
use Illuminate\Support\Facades\Route;

Route::get('/health', fn () => response()->json(['status' => 'ok', 'app' => 'Dhahariyen API v1']));

// Auth
Route::post('/auth/register-warung', [AuthController::class, 'registerWarung'])->middleware('throttle:public-order');
Route::post('/auth/login', [AuthController::class, 'login'])->middleware('throttle:login');

// Publik tanpa login (pelanggan QR meja)
Route::prefix('public')->middleware('throttle:public-api')->group(function () {
    Route::get('/meja/{kode_qr}', [PublicOrderController::class, 'meja']);
    Route::post('/orders', [PublicOrderController::class, 'storeOrder'])->middleware('throttle:public-order');
    Route::get('/orders/{nomor}', [PublicOrderController::class, 'showOrder']);
    Route::post('/orders/{nomor}/klaim-bayar', [PublicOrderController::class, 'klaimBayar']);
    Route::get('/orders/{nomor}/nota', [PublicOrderController::class, 'nota']);
});

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/auth/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);

    // Warung
    Route::get('/warung', [WarungController::class, 'show']);
    Route::put('/warung', [WarungController::class, 'update']);
    Route::put('/warung/status', [WarungController::class, 'updateStatus']);
    Route::get('/warung/jam-operasional', [WarungController::class, 'jamOperasional']);
    Route::put('/warung/jam-operasional', [WarungController::class, 'updateJamOperasional']);
    Route::post('/warung/qris-image', [WarungController::class, 'uploadQrisImage']);

    // Staf
    Route::get('/users', [UserController::class, 'index']);
    Route::post('/users', [UserController::class, 'store']);
    Route::get('/users/{user}', [UserController::class, 'show']);
    Route::put('/users/{user}', [UserController::class, 'update']);
    Route::delete('/users/{user}', [UserController::class, 'destroy']);
    Route::post('/users/{user}/reset-pin', [UserController::class, 'resetPin']);
    Route::patch('/users/{user}/active', [UserController::class, 'toggleActive']);

    // Kategori & Menu
    Route::get('/kategori', [KategoriController::class, 'index']);
    Route::post('/kategori', [KategoriController::class, 'store']);
    Route::put('/kategori/{kategori}', [KategoriController::class, 'update']);
    Route::delete('/kategori/{kategori}', [KategoriController::class, 'destroy']);

    Route::get('/menu', [MenuController::class, 'index']);
    Route::post('/menu', [MenuController::class, 'store']);
    Route::get('/menu/{menu}', [MenuController::class, 'show']);
    Route::put('/menu/{menu}', [MenuController::class, 'update']);
    Route::delete('/menu/{menu}', [MenuController::class, 'destroy']);
    Route::patch('/menu/{menu}/tersedia', [MenuController::class, 'toggleTersedia']);
    Route::get('/menu/{menu}/varian', [MenuController::class, 'listVarian']);
    Route::post('/menu/{menu}/varian', [MenuController::class, 'storeVarian']);
    Route::put('/menu/{menu}/varian/{varian}', [MenuController::class, 'updateVarian']);
    Route::delete('/menu/{menu}/varian/{varian}', [MenuController::class, 'destroyVarian']);
    Route::put('/menu/{menu}/resep', [MenuController::class, 'syncResep']);
    Route::put('/menu/{menu}/bundling', [MenuController::class, 'syncBundling']);

    // Bahan & Pemasok
    Route::get('/bahan', [BahanController::class, 'index']);
    Route::post('/bahan', [BahanController::class, 'store']);
    Route::post('/bahan/import-harga-csv', [BahanController::class, 'importHargaCsv']);
    Route::get('/bahan/{bahan}', [BahanController::class, 'show']);
    Route::put('/bahan/{bahan}', [BahanController::class, 'update']);
    Route::delete('/bahan/{bahan}', [BahanController::class, 'destroy']);
    Route::post('/bahan/{bahan}/harga', [BahanController::class, 'recordHarga']);
    Route::get('/bahan/{bahan}/riwayat-harga', [BahanController::class, 'riwayatHarga']);

    Route::get('/pemasok', [PemasokController::class, 'index']);
    Route::post('/pemasok', [PemasokController::class, 'store']);
    Route::put('/pemasok/{pemasok}', [PemasokController::class, 'update']);
    Route::delete('/pemasok/{pemasok}', [PemasokController::class, 'destroy']);

    // Meja
    Route::get('/meja', [MejaController::class, 'index']);
    Route::post('/meja', [MejaController::class, 'store']);
    Route::put('/meja/{meja}', [MejaController::class, 'update']);
    Route::delete('/meja/{meja}', [MejaController::class, 'destroy']);
    Route::get('/meja/{meja}/qr', [MejaController::class, 'qr']);

    // Pesanan
    Route::get('/orders', [OrderController::class, 'index']);
    Route::post('/orders', [OrderController::class, 'store']);
    Route::get('/orders/{order}', [OrderController::class, 'show']);
    Route::post('/orders/{order}/transisi', [OrderController::class, 'transisi']);
    Route::post('/orders/{order}/cancel', [OrderController::class, 'cancel']);

    // Pembayaran
    Route::post('/orders/{order}/payments', [PaymentController::class, 'store']);
    Route::post('/payments/{payment}/verify', [PaymentController::class, 'verify']);

    // Pengantaran
    Route::get('/deliveries', [DeliveryController::class, 'index']);
    Route::put('/orders/{order}/delivery', [DeliveryController::class, 'upsertForOrder']);
    Route::post('/deliveries/{delivery}/assign', [DeliveryController::class, 'assign']);
    Route::post('/deliveries/{delivery}/status', [DeliveryController::class, 'updateStatus']);

    // Shift Kasir
    Route::get('/shifts/current', [ShiftController::class, 'current']);
    Route::post('/shifts/open', [ShiftController::class, 'open']);
    Route::post('/shifts/{shift}/close', [ShiftController::class, 'close']);

    // Laporan
    Route::get('/laporan/ringkasan', [LaporanController::class, 'ringkasan']);
    Route::get('/laporan/dana-bersih', [LaporanController::class, 'danaBersih']);
    Route::get('/laporan/menu-terlaris', [LaporanController::class, 'menuTerlaris']);
    Route::get('/laporan/shift', [LaporanController::class, 'shift']);

    // Analitik & Peringatan Margin
    Route::get('/analitik/perkiraan-mingguan', [AnalitikController::class, 'perkiraanMingguan']);
    Route::get('/analitik/harga-bahan', [AnalitikController::class, 'hargaBahan']);
    Route::get('/analitik/rekomendasi', [AnalitikController::class, 'rekomendasi']);
    Route::patch('/rekomendasi/{rekomendasi}', [AnalitikController::class, 'updateRekomendasi']);
    Route::get('/peringatan-margin', [AnalitikController::class, 'peringatanMargin']);
    Route::patch('/peringatan-margin/{peringatan}', [AnalitikController::class, 'updatePeringatanMargin']);
});
