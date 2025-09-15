<?php

namespace App\Filament\Resources;

use App\Filament\Resources\NilaiKriteriaResource\Pages;
use App\Filament\Resources\NilaiKriteriaResource\RelationManagers;
use App\Models\NilaiKriteria;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class NilaiKriteriaResource extends Resource
{
    protected static ?string $model = NilaiKriteria::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';
    protected static ?string $navigationGroup = 'Master Data';
    protected static ?string $pluralModelLabel = 'Nilai Kriteria';
    protected static ?string $modelLabel = 'Nilai Kriteria';
    protected static ?int $navigationSort = 3;

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Select::make('alternatif_id')
                    ->label('Nama UKM')
                    ->relationship('alternatif', 'nama')
                    ->searchable()
                    ->preload()
                    ->required(),
                Forms\Components\Select::make('kriteria_id')
                    ->relationship('kriteria', 'nama')
                    ->searchable()
                    ->preload()
                    ->required(),
                Forms\Components\TextInput::make('nilai')
                    ->required()
                    ->numeric(),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('alternatif.nama')
                    ->label('Nama UKM')
                    ->sortable()
                    ->searchable(),
                Tables\Columns\TextColumn::make('kriteria.nama')
                    ->label('Kriteria')
                    ->sortable()
                    ->searchable(),
                Tables\Columns\TextColumn::make('nilai')
                    ->numeric()
                    ->sortable(),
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
            'index' => Pages\ListNilaiKriterias::route('/'),
            'create' => Pages\CreateNilaiKriteria::route('/create'),
            'view' => Pages\ViewNilaiKriteria::route('/{record}'),
            'edit' => Pages\EditNilaiKriteria::route('/{record}/edit'),
        ];
    }
}
