<?php

use App\Http\Controllers\AuthUserController;
use App\Http\Controllers\AuthAdminController;
use App\Http\Controllers\BienController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AchatController;
use App\Http\Controllers\LocationController;
use App\Http\Controllers\VisiteController;

// ================= ROUTES PUBLIQUES =================
// Authentification Admin
Route::post('/register', [AuthAdminController::class, 'register']);
Route::post('/login', [AuthAdminController::class, 'login']);

// Authentification Utilisateur (Client)
Route::post('/user/register', [AuthUserController::class, 'register']);
Route::post('/user/login', [AuthUserController::class, 'login']);

// Consultation des biens (Accessible sans connexion pour Flutter)
Route::get('/biens', [BienController::class, 'index']);
Route::get('/biens/{id}', [BienController::class, 'show']);


// ================= ROUTES PROTÉGÉES ADMIN =================
Route::middleware(['auth:sanctum', 'admin'])->group(function () {
    Route::post('/admin/logout', [AuthAdminController::class, 'logout']);

    // Gestion des biens par l'administrateur
    Route::post('/biens', [BienController::class, 'store']);       // Ajouter un bien
    Route::put('/biens/{id}', [BienController::class, 'update']);    // Modifier un bien
    Route::delete('/biens/{id}', [BienController::class, 'destroy']); // Supprimer un bien

});


// ================= ROUTES PROTÉGÉES USER =================
Route::middleware('auth:sanctum')->group(function () {
    Route::post('/user/logout', [AuthUserController::class, 'logout']);
            // ACHATS
    Route::get('/achats', [AchatController::class, 'index']);
    Route::post('/achats', [AchatController::class, 'store']);
    Route::get('/achats/{id}', [AchatController::class, 'show']);

    // LOCATIONS
    Route::get('/locations', [LocationController::class, 'index']);
    Route::post('/locations', [LocationController::class, 'store']);
    Route::get('/locations/{id}', [LocationController::class, 'show']);

    // VISITES
    Route::get('/visites', [VisiteController::class, 'index']);
    Route::post('/visites', [VisiteController::class, 'store']);
    Route::get('/visites/{id}', [VisiteController::class, 'show']);
});
