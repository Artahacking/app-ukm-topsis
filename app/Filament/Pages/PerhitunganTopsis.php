<?php

namespace App\Filament\Pages;

use App\Models\Alternatif;
use App\Models\Kriteria;
use App\Models\NilaiKriteria;
use Filament\Pages\Page;
use Illuminate\Support\Facades\Auth;


class PerhitunganTopsis extends Page
{
    protected static ?string $navigationIcon = 'heroicon-o-document-text';
    protected static ?string $navigationGroup = 'Algoritma';
    protected static ?int $navigationSort = 2;
    protected static string $view = 'filament.pages.perhitungan-topsis';

    public $alternatifs = [];
    public $kriterias = [];
    public $matriks = [];
    public $normalisasi = [];
    public $tertimbang = [];
    public $idealPositif = [];
    public $idealNegatif = [];
    public $jarakPositif = [];
    public $jarakNegatif = [];
    public $preferensi = [];

    public function mount(): void
    {
        $this->alternatifs = Alternatif::all();
        $this->kriterias = Kriteria::all();
        $nilai = NilaiKriteria::all();

        // Matriks Keputusan
        $matriks = [];
        foreach ($this->alternatifs as $alt) {
            foreach ($this->kriterias as $krit) {
                $nilaiKrit = $nilai->where('alternatif_id', $alt->id)->where('kriteria_id', $krit->id)->first();
                $matriks[$alt->id][$krit->id] = $nilaiKrit ? $nilaiKrit->nilai : 0;
            }
        }

        // Normalisasi
        $pembagi = [];
        foreach ($this->kriterias as $krit) {
            $jumlah = 0;
            foreach ($this->alternatifs as $alt) {
                $jumlah += pow($matriks[$alt->id][$krit->id], 2);
            }
            $pembagi[$krit->id] = sqrt($jumlah);
        }

        $normalisasi = [];
        foreach ($this->alternatifs as $alt) {
            foreach ($this->kriterias as $krit) {
                $normalisasi[$alt->id][$krit->id] = $matriks[$alt->id][$krit->id] / ($pembagi[$krit->id] ?: 1);
            }
        }

        // Tertimbang
        $tertimbang = [];
        foreach ($this->alternatifs as $alt) {
            foreach ($this->kriterias as $krit) {
                $tertimbang[$alt->id][$krit->id] = $normalisasi[$alt->id][$krit->id] * $krit->bobot;
            }
        }

        // Ideal Positif dan Negatif
        $idealPositif = [];
        $idealNegatif = [];
        foreach ($this->kriterias as $krit) {
            $values = array_column(array_map(fn($altId) => $tertimbang[$altId][$krit->id], array_keys($tertimbang)), null);
            if ($krit->tipe === 'benefit') {
                $idealPositif[$krit->id] = max($values);
                $idealNegatif[$krit->id] = min($values);
            } else {
                $idealPositif[$krit->id] = min($values);
                $idealNegatif[$krit->id] = max($values);
            }
        }

        // Jarak Positif & Negatif
        $dPositif = [];
        $dNegatif = [];
        foreach ($this->alternatifs as $alt) {
            $dPlus = 0;
            $dMin = 0;
            foreach ($this->kriterias as $krit) {
                $dPlus += pow($tertimbang[$alt->id][$krit->id] - $idealPositif[$krit->id], 2);
                $dMin += pow($tertimbang[$alt->id][$krit->id] - $idealNegatif[$krit->id], 2);
            }
            $dPositif[$alt->id] = sqrt($dPlus);
            $dNegatif[$alt->id] = sqrt($dMin);
        }

        // Preferensi
        $preferensi = [];
        foreach ($this->alternatifs as $alt) {
            $v = ($dPositif[$alt->id] + $dNegatif[$alt->id]) ?: 1;
            $preferensi[$alt->id] = $dNegatif[$alt->id] / $v;
        }

        arsort($preferensi);

        // Simpan ke variabel public
        $this->matriks = $matriks;
        $this->normalisasi = $normalisasi;
        $this->tertimbang = $tertimbang;
        $this->idealPositif = $idealPositif;
        $this->idealNegatif = $idealNegatif;
        $this->jarakPositif = $dPositif;
        $this->jarakNegatif = $dNegatif;
        $this->preferensi = $preferensi;
    }

    public static function canView(): bool
    {
        return Auth::user()?->hasRole('super_admin') ?? false;
    }

    public static function shouldRegisterNavigation(): bool
    {
        return Auth::user()?->hasRole('super_admin') ?? false;
    }
}


