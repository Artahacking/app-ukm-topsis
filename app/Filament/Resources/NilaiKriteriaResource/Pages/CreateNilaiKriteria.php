<?php

namespace App\Filament\Resources\NilaiKriteriaResource\Pages;

use App\Filament\Resources\NilaiKriteriaResource;
use Filament\Actions;
use Filament\Resources\Pages\CreateRecord;

class CreateNilaiKriteria extends CreateRecord
{
    protected static string $resource = NilaiKriteriaResource::class;

    protected function getRedirectUrl(): string
    {
        return $this->getResource()::getUrl('index');
    }
}
