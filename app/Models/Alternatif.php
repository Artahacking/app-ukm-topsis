<?php

namespace App\Models;

use App\Models\NilaiKriteria;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Alternatif extends Model
{
    use HasFactory;

    protected $fillable = ['nama', 'keterangan'];

    public function nilaiKriterias()
    {
        return $this->hasMany(NilaiKriteria::class);
    }
}

