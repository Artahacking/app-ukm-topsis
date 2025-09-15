<x-filament::page>
    <div class="space-y-6">
        {{-- Langkah: Matriks Keputusan --}}
        <x-filament::section class="rounded-lg shadow-sm">
            <h3 class="text-lg font-semibold text-primary-600 mb-4">1. Matriks Keputusan</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                Alternatif</th>
                            @foreach ($this->kriterias as $k)
                                <th scope="col"
                                    class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                    {{ $k->nama }}</th>
                            @endforeach
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        @foreach ($this->alternatifs as $alt)
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900">{{ $alt->nama }}
                                </td>
                                @foreach ($this->kriterias as $k)
                                    <td class="px-6 py-4 whitespace-nowrap text-gray-500">
                                        {{ $this->matriks[$alt->id][$k->id] }}</td>
                                @endforeach
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </x-filament::section>

        {{-- Langkah: Normalisasi --}}
        <x-filament::section class="rounded-lg shadow-sm">
            <h3 class="text-lg font-semibold text-primary-600 mb-4">2. Matriks Normalisasi</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                Alternatif</th>
                            @foreach ($this->kriterias as $k)
                                <th scope="col"
                                    class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                    {{ $k->nama }}</th>
                            @endforeach
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        @foreach ($this->alternatifs as $alt)
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900">{{ $alt->nama }}
                                </td>
                                @foreach ($this->kriterias as $k)
                                    <td class="px-6 py-4 whitespace-nowrap text-gray-500">
                                        {{ number_format($this->normalisasi[$alt->id][$k->id], 4) }}</td>
                                @endforeach
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </x-filament::section>

        {{-- Langkah: Matriks Tertimbang --}}
        <x-filament::section class="rounded-lg shadow-sm">
            <h3 class="text-lg font-semibold text-primary-600 mb-4">3. Matriks Tertimbang</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                Alternatif</th>
                            @foreach ($this->kriterias as $k)
                                <th scope="col"
                                    class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                    {{ $k->nama }}</th>
                            @endforeach
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        @foreach ($this->alternatifs as $alt)
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900">{{ $alt->nama }}
                                </td>
                                @foreach ($this->kriterias as $k)
                                    <td class="px-6 py-4 whitespace-nowrap text-gray-500">
                                        {{ number_format($this->tertimbang[$alt->id][$k->id], 4) }}</td>
                                @endforeach
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </x-filament::section>

        {{-- Langkah: Solusi Ideal --}}
        <x-filament::section class="rounded-lg shadow-sm">
            <h3 class="text-lg font-semibold text-primary-600 mb-4">4. Solusi Ideal Positif & Negatif</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="bg-green-50 p-4 rounded-lg border border-green-100">
                    <h4 class="font-bold text-green-700 mb-3">Solusi Ideal Positif (A⁺)</h4>
                    <div class="overflow-x-auto">
                        <table class="min-w-full divide-y divide-green-200">
                            <thead class="bg-green-100">
                                <tr>
                                    @foreach ($this->kriterias as $k)
                                        <th scope="col"
                                            class="px-4 py-2 text-left text-xs font-medium text-green-800 uppercase tracking-wider">
                                            {{ $k->nama }}</th>
                                    @endforeach
                                </tr>
                            </thead>
                            <tbody class="bg-green-50 divide-y divide-green-200">
                                <tr>
                                    @foreach ($this->kriterias as $k)
                                        <td class="px-4 py-2 whitespace-nowrap text-green-700 font-bold text-center">
                                            {{ number_format($this->idealPositif[$k->id], 4) }}
                                        </td>
                                    @endforeach
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="bg-red-50 p-4 rounded-lg border border-red-100">
                    <h4 class="font-bold text-red-700 mb-3">Solusi Ideal Negatif (A⁻)</h4>
                    <div class="overflow-x-auto">
                        <table class="min-w-full divide-y divide-red-200">
                            <thead class="bg-red-100">
                                <tr>
                                    @foreach ($this->kriterias as $k)
                                        <th scope="col"
                                            class="px-4 py-2 text-left text-xs font-medium text-red-800 uppercase tracking-wider">
                                            {{ $k->nama }}</th>
                                    @endforeach
                                </tr>
                            </thead>
                            <tbody class="bg-red-50 divide-y divide-red-200">
                                <tr>
                                    @foreach ($this->kriterias as $k)
                                        <td class="px-4 py-2 whitespace-nowrap text-red-700 font-bold text-center">
                                            {{ number_format($this->idealNegatif[$k->id], 4) }}
                                        </td>
                                    @endforeach
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </x-filament::section>

        {{-- Langkah: Jarak Solusi Ideal --}}
        <x-filament::section class="rounded-lg shadow-sm">
            <h3 class="text-lg font-semibold text-primary-600 mb-4">5. Jarak ke Solusi Ideal (D⁺ dan D⁻)</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                Alternatif</th>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                D⁺ (Jarak ke Ideal Positif)</th>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                D⁻ (Jarak ke Ideal Negatif)</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        @foreach ($this->alternatifs as $alt)
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900">{{ $alt->nama }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-red-600 font-medium">
                                    {{ number_format($this->jarakPositif[$alt->id], 4) }}</td>
                                <td class="px-6 py-4 whitespace-nowrap text-green-600 font-medium">
                                    {{ number_format($this->jarakNegatif[$alt->id], 4) }}</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </x-filament::section>

        {{-- Langkah: Hasil Akhir --}}
        <x-filament::section class="rounded-lg shadow-sm">
            <h3 class="text-lg font-semibold text-primary-600 mb-4">6. Ranking</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                Alternatif</th>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                Nilai Preferensi</th>
                            <th scope="col"
                                class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                Peringkat</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        @php $no = 1; @endphp
                        @foreach ($this->preferensi as $altId => $v)
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900">
                                    {{ \App\Models\Alternatif::find($altId)->nama }}</td>
                                <td class="px-6 py-4 whitespace-nowrap text-blue-600 font-bold">
                                    {{ number_format($v, 4) }}</td>
                                <td class="px-6 py-4 whitespace-nowrap text-gray-900 font-medium">{{ $no++ }}
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </x-filament::section>
    </div>
</x-filament::page>
