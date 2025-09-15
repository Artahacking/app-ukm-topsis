<?php

namespace App\Filament\Resources\LeadersResource\Pages;

use App\Filament\Resources\LeadersResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditLeaders extends EditRecord
{
    protected static string $resource = LeadersResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\ViewAction::make(),
            Actions\DeleteAction::make(),
        ];
    }
}
