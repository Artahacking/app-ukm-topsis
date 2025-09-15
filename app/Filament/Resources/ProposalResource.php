<?php

namespace App\Filament\Resources;

use App\Filament\Resources\ProposalResource\Pages;
use App\Filament\Resources\ProposalResource\RelationManagers;
use App\Models\Proposal;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use Illuminate\Support\Facades\Auth;

class ProposalResource extends Resource
{
    protected static ?string $model = Proposal::class;

    protected static ?string $navigationIcon = 'heroicon-o-document-text';
    protected static ?string $navigationGroup = 'Manajeman';
    protected static ?string $pluralModelLabel = 'Proposal';
    protected static ?string $modelLabel = 'Proposal';
    protected static ?int $navigationSort = 3;

    public static function form(Form $form): Form
{
    $isView = request()->routeIs('filament.admin.resources.proposals.view');

    if ($isView) {
        return $form->schema([
            Forms\Components\Placeholder::make('judul')
                ->label('Judul')
                ->content(fn ($record) => $record->judul),

            Forms\Components\Placeholder::make('deskripsi')
                ->label('Deskripsi')
                ->content(fn ($record) => $record->deskripsi),

            Forms\Components\Placeholder::make('status')
                ->label('Status')
                ->content(fn ($record) => ucfirst($record->status)),

            Forms\Components\Placeholder::make('keterangan')
                ->label('Keterangan dari Admin')
                ->content(fn ($record) => $record->keterangan ?? 'Belum ada keterangan'),
        ]);
    }

    return $form->schema([
        Forms\Components\Hidden::make('user_id')->default(auth()->id()),

        Forms\Components\Section::make('Informasi Proposal')
            ->schema([
                Forms\Components\TextInput::make('judul')
                    ->required()
                    ->maxLength(255)
                    ->label('Judul Proposal'),

                Forms\Components\Textarea::make('deskripsi')
                    ->columnSpanFull()
                    ->label('Deskripsi Singkat'),
            ]),

        Forms\Components\Section::make('Dokumen Proposal')
            ->schema([
                Forms\Components\FileUpload::make('file_proposal')
                    ->label('File Proposal')
                    ->directory('proposals')
                    ->preserveFilenames()
                    ->acceptedFileTypes(['application/pdf'])
                    ->maxSize(10240) // 10MB
                    ->downloadable()
                    ->openable()
                    ->required(),
            ]),

        Forms\Components\Section::make('Status Proposal')
            ->schema([
                Forms\Components\Select::make('status')
                    ->options([
                        'pending' => 'Pending',
                        'disetujui' => 'Disetujui',
                        'ditolak' => 'Ditolak',
                    ])
                    ->default('pending')
                    ->visible(fn () => auth()->user()->hasRole('super_admin'))
                    ->required(fn () => auth()->user()->hasRole('super_admin')),

                Forms\Components\Textarea::make('keterangan')
                    ->label('Keterangan')
                    ->placeholder('Berikan keterangan jika proposal ditolak')
                    ->visible(fn () => auth()->user()->hasRole('super_admin'))
                    ->maxLength(500),
            ])
            ->visible(fn () => auth()->user()->hasRole('super_admin')),
    ]);
}


    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('user.name')
                    ->label('Pemohon')
                    ->sortable()
                    ->searchable(),

                Tables\Columns\TextColumn::make('judul')
                    ->searchable()
                    ->limit(50)
                    ->tooltip(fn ($record) => $record->judul),

                Tables\Columns\TextColumn::make('file_proposal')
                    ->label('File')
                    ->formatStateUsing(fn () => 'Download')
                    ->url(fn ($record) => storage_path('app/public/'.$record->file_proposal), true),

                Tables\Columns\TextColumn::make('status')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'disetujui' => 'success',
                        'ditolak' => 'danger',
                        default => 'warning',
                    })
                    ->formatStateUsing(fn ($state) => ucfirst($state)),

                Tables\Columns\TextColumn::make('keterangan')
                    ->default('Masih Di Tinjau')
                    ->sortable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->options([
                        'pending' => 'Pending',
                        'disetujui' => 'Disetujui',
                        'ditolak' => 'Ditolak',
                    ]),

                Tables\Filters\Filter::make('proposal_saya')
                    ->label('Hanya Proposal Saya')
                    ->query(fn (Builder $query): Builder => $query->where('user_id', auth()->id()))
                    ->visible(fn () => !auth()->user()->hasRole('super_admin')),
            ])
            ->actions([
                Tables\Actions\ViewAction::make()
                    ->visible(fn ($record) => auth()->user()->can('view', $record)),

                Tables\Actions\EditAction::make()
                    ->visible(fn ($record) => auth()->user()->can('update', $record)),

                Tables\Actions\DeleteAction::make()
                    ->visible(fn ($record) => auth()->user()->can('delete', $record)),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make()
                        ->visible(fn () => auth()->user()->hasRole('super_admin')),
                ]),
            ])
            ->emptyStateActions([
                Tables\Actions\CreateAction::make(),
            ]);
    }

    public static function getEloquentQuery(): Builder
    {
        return parent::getEloquentQuery()
            ->when(
                !auth()->user()->hasRole('super_admin'),
                fn ($query) => $query->where('user_id', auth()->id())
            );
    }

    public static function getRelations(): array
    {
        return [
            // Tambahkan relation managers jika diperlukan
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListProposals::route('/'),
            'create' => Pages\CreateProposal::route('/create'),
            'edit' => Pages\EditProposal::route('/{record}/edit'),
        ];
    }

    public static function shouldRegisterNavigation(): bool
    {
        return auth()->check() && auth()->user()->can('viewAny', self::$model);
    }

}
