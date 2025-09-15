<?php

namespace App\Filament\Resources\NilaiKriteriaResource\Pages;

use App\Filament\Resources\NilaiKriteriaResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListNilaiKriterias extends ListRecords
{
    protected static string $resource = NilaiKriteriaResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
