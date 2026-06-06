@extends('layout')

@section('title')

    @isset($bien)
        Modifier un Bien
    @else
        Ajouter un Bien
    @endisset

@endsection

@section('content')

<div class="max-w-3xl mx-auto p-6">

    <div class="bg-white shadow-lg rounded-lg p-6">

        <h2 class="text-2xl font-bold mb-6">

            @isset($bien)
                Modifier le Bien
            @else
                Ajouter un Bien
            @endisset

        </h2>

        <form
            action="@isset($bien) {{ route('biens.update',$bien->id) }} @else {{ route('biens.store') }} @endisset"
            method="POST"
            enctype="multipart/form-data"
        >

            @csrf

            @isset($bien)
                @method('PUT')
            @endisset

            <div class="mb-4">
                <label class="block mb-2 font-medium">
                    Titre
                </label>

                <input
                    type="text"
                    name="titre"
                    value="{{ old('titre', $bien->titre ?? '') }}"
                    class="w-full border rounded p-3"
                >
            </div>

            <div class="mb-4">
                <label class="block mb-2 font-medium">
                    Description
                </label>

                <textarea
                    name="description"
                    rows="4"
                    class="w-full border rounded p-3"
                >{{ old('description', $bien->description ?? '') }}</textarea>
            </div>

            <div class="mb-4">
                <label class="block mb-2 font-medium">
                    Prix
                </label>

                <input
                    type="number"
                    name="prix"
                    value="{{ old('prix', $bien->prix ?? '') }}"
                    class="w-full border rounded p-3"
                >
            </div>

            <div class="grid grid-cols-2 gap-4">

                <div>
                    <label class="block mb-2 font-medium">
                        Type
                    </label>

                    <input
                        type="text"
                        name="type"
                        value="{{ old('type', $bien->type ?? '') }}"
                        class="w-full border rounded p-3"
                    >
                </div>

                <div>
                    <label class="block mb-2 font-medium">
                        Statut
                    </label>

                    <input
                        type="text"
                        name="statut"
                        value="{{ old('statut', $bien->statut ?? '') }}"
                        class="w-full border rounded p-3"
                    >
                </div>

            </div>

            <div class="grid grid-cols-2 gap-4 mt-4">

                <div>
                    <label class="block mb-2 font-medium">
                        Nombre de chambres
                    </label>

                    <input
                        type="number"
                        name="nombre_chambre"
                        value="{{ old('nombre_chambre', $bien->nombre_chambre ?? '') }}"
                        class="w-full border rounded p-3"
                    >
                </div>

                <div>
                    <label class="block mb-2 font-medium">
                        Nombre de salles de bain
                    </label>

                    <input
                        type="number"
                        name="nombre_sallebain"
                        value="{{ old('nombre_sallebain', $bien->nombre_sallebain ?? '') }}"
                        class="w-full border rounded p-3"
                    >
                </div>

            </div>

            <div class="mt-4">

                <label class="block mb-2 font-medium">
                    Image
                </label>

                <input
                    type="file"
                    name="image"
                    class="w-full border rounded p-3"
                >

                @isset($bien)

                    @if($bien->image)

                        <img
                            src="{{ asset('storage/'.$bien->image) }}"
                            class="w-32 h-32 mt-3 rounded object-cover"
                        >

                    @endif

                @endisset

            </div>

            <div class="mt-6 flex gap-3">

                <button
                    type="submit"
                    class="bg-indigo-600 hover:bg-indigo-700 text-white px-6 py-3 rounded"
                >
                    Enregistrer
                </button>

                <a href="{{ route('biens.index') }}"
                   class="bg-gray-500 hover:bg-gray-600 text-white px-6 py-3 rounded">
                    Retour
                </a>

            </div>

        </form>

    </div>

</div>

@endsection