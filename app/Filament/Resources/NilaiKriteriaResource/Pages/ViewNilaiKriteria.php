<?php

namespace App\Filament\Resources\NilaiKriteriaResource\Pages;

use App\Filament\Resources\NilaiKriteriaResource;
use Filament\Actions;
use Filament\Resources\Pages\ViewRecord;

class ViewNilaiKriteria extends ViewRecord
{
    protected static string $resource = NilaiKriteriaResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\EditAction::make(),
        ];
    }
}
