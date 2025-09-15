<?php

use Illuminate\Support\Facades\Route;


Route::get('/', \App\Livewire\Pages\Home::class)->name('home');
// Route::get('/', \App\Livewire\Pages\Home::class)->name('about');

Route::get('/login', function () {
    return redirect('/admin');
});
