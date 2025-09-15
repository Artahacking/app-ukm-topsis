<?php

namespace App\Filament\Resources\NilaiKriteriaResource\Pages;

use App\Filament\Resources\NilaiKriteriaResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditNilaiKriteria extends EditRecord
{
    protected static string $resource = NilaiKriteriaResource::class;

    protected function getRedirectUrl(): string
    {
        return $this->getResource()::getUrl('index');
    }
}
