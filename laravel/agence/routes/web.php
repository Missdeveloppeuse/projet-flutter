<?php

use App\Http\Controllers\AdminWebAuthController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\BienWebController;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/login', function () {
    return view('auth.login');
})->name('login');

Route::post('/login', [AdminWebAuthController::class, 'login'])
    ->name('login.post');


Route::get('/register', function () {
    return view('auth.register');
})->name('register');

Route::post('/register', [AdminWebAuthController::class, 'register'])
    ->name('register.post');


Route::post('/logout', [AdminWebAuthController::class, 'logout'])
    ->name('logout');
  
Route::get('/home', function () {
    return view('page.home');
})->name('home');


Route::get('/biens', [BienWebController::class, 'index'])
    ->name('biens.index');

Route::get('/biens/create', [BienWebController::class, 'create'])
    ->name('biens.create');

Route::post('/biens', [BienWebController::class, 'store'])
    ->name('biens.store');

Route::get('/biens/{id}/edit', [BienWebController::class, 'edit'])
    ->name('biens.edit');

Route::put('/biens/{id}', [BienWebController::class, 'update'])
    ->name('biens.update');

Route::delete('/biens/{id}', [BienWebController::class, 'destroy'])
    ->name('biens.destroy');