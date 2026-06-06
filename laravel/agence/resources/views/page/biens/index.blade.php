@extends('layout')

@section('title', 'Biens')

@section('content')

<div class="max-w-7xl mx-auto p-6">

    @if(session('success'))
        <div class="bg-green-100 text-green-700 p-4 rounded mb-4">
            {{ session('success') }}
        </div>
    @endif

    <div class="flex justify-between items-center mb-6">

        <h2 class="text-3xl font-bold text-gray-800">
            Liste des Biens
        </h2>

        <a href="{{ route('biens.create') }}"
           class="bg-indigo-600 hover:bg-indigo-700 text-white px-4 py-2 rounded-lg">
            + Ajouter un bien
        </a>

    </div>

    <div class="bg-white shadow rounded-lg overflow-hidden">

        <table class="w-full">

            <thead class="bg-gray-100">

                <tr>
                    <th class="p-4 text-left">Image</th>
                    <th class="p-4 text-left">Titre</th>
                    <th class="p-4 text-left">Prix</th>
                    <th class="p-4 text-left">Type</th>
                    <th class="p-4 text-left">Statut</th>
                    <th class="p-4 text-left">Actions</th>
                </tr>

            </thead>

            <tbody>

                @forelse($biens as $bien)

                    <tr class="border-t">

                        <td class="p-4">

                            @if($bien->image)
                                <img
                                    src="{{ asset('storage/'.$bien->image) }}"
                                    class="w-20 h-20 object-cover rounded"
                                >
                            @else
                                <span class="text-gray-400">
                                    Aucune image
                                </span>
                            @endif

                        </td>

                        <td class="p-4">
                            {{ $bien->titre }}
                        </td>

                        <td class="p-4">
                            {{ number_format($bien->prix, 0, ',', ' ') }} FCFA
                        </td>

                        <td class="p-4">
                            {{ $bien->type }}
                        </td>

                        <td class="p-4">
                            {{ $bien->statut }}
                        </td>

                        <td class="p-4 flex gap-2">

                            <a href="{{ route('biens.edit', $bien->id) }}"
                               class="bg-yellow-500 hover:bg-yellow-600 text-white px-3 py-2 rounded">
                                Modifier
                            </a>

                            <form
                                action="{{ route('biens.destroy', $bien->id) }}"
                                method="POST"
                                onsubmit="return confirm('Supprimer ce bien ?')"
                            >
                                @csrf
                                @method('DELETE')

                                <button
                                    type="submit"
                                    class="bg-red-500 hover:bg-red-600 text-white px-3 py-2 rounded"
                                >
                                    Supprimer
                                </button>

                            </form>

                        </td>

                    </tr>

                @empty

                    <tr>
                        <td colspan="6" class="p-6 text-center text-gray-500">
                            Aucun bien enregistré.
                        </td>
                    </tr>

                @endforelse

            </tbody>

        </table>

    </div>

</div>

@endsection