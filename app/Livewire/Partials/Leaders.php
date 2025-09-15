<?php

namespace App\Livewire\Partials;

use App\Models\Leaders as Lead;
use Livewire\Component;

class Leaders extends Component
{
    public function render()
    {
        $pengurus = Lead::all();

        return view('livewire.partials.leaders', compact('pengurus'));
    }
}
