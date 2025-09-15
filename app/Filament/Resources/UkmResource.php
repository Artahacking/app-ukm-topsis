<?php

namespace App\Filament\Resources;

use App\Filament\Resources\UkmResource\Pages;
use App\Filament\Resources\UkmResource\RelationManagers;
use App\Models\Ukm;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class UkmResource extends Resource
{
    protected static ?string $model = Ukm::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';
    protected static ?string $navigationGroup = 'Frontend';
    protected static ?string $pluralModelLabel = 'List UKM';
    protected static ?string $modelLabel = 'List UKM';
    protected static ?int $navigationSort = 1;

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\TextInput::make('nama_ukm')
                    ->required()
                    ->maxLength(255),
                Forms\Components\Textarea::make('deskripsi')
                    ->columnSpanFull(),
                 Forms\Components\FileUpload::make('gambar')
                    ->disk('public')
                    ->visibility('public')
                    ->image()
                    ->imagePreviewHeight('200')
                    ->columnSpanFull(),
                    ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('nama_ukm')
                    ->searchable(),
                Tables\Columns\ImageColumn::make('gambar')
                    ->disk('public')
                    ->height(80),
                Tables\Columns\TextColumn::make('created_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
                Tables\Columns\TextColumn::make('updated_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
            ])
            ->filters([
                //
            ])
            ->actions([
                Tables\Actions\ViewAction::make(),
                Tables\Actions\EditAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListUkms::route('/'),
            'create' => Pages\CreateUkm::route('/create'),
            'view' => Pages\ViewUkm::route('/{record}'),
            'edit' => Pages\EditUkm::route('/{record}/edit'),
        ];
    }
}
