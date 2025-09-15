<?php

namespace App\Filament\Resources\LeadersResource\Pages;

use App\Filament\Resources\LeadersResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListLeaders extends ListRecords
{
    protected static string $resource = LeadersResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
