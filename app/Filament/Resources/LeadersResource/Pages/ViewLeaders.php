<?php

namespace App\Filament\Resources\LeadersResource\Pages;

use App\Filament\Resources\LeadersResource;
use Filament\Actions;
use Filament\Resources\Pages\ViewRecord;

class ViewLeaders extends ViewRecord
{
    protected static string $resource = LeadersResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\EditAction::make(),
        ];
    }
}
