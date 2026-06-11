<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\BudgetController;

Route::post('/calculate', [BudgetController::class, 'calculate']);
Route::get('/history/{user_id}', [BudgetController::class, 'history']);
Route::put('/update/{id}', [BudgetController::class, 'update']);
Route::delete('/delete/{id}', [BudgetController::class, 'destroy']);
Route::get('/public-history', [BudgetController::class, 'publicHistory']);