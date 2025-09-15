<?php

namespace App\Livewire\Partials;

use App\Models\Ukm;
use Livewire\Component;

class UkmList extends Component
{
    public function render()
    {
        $ukms = Ukm::all();

        return view('livewire.partials.ukm-list', compact('ukms'));
    }
}
