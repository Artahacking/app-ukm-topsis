<?php

namespace App\Models;

use App\Models\NilaiKriteria;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Kriteria extends Model
{
    use HasFactory;

    protected $fillable = ['nama', 'bobot', 'tipe'];

    public function nilaiKriterias()
    {
        return $this->hasMany(NilaiKriteria::class);
    }
}
