<?php

namespace App\Http\Controllers;

use App\Models\Bien;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class BienWebController extends Controller
{
    // Liste des biens
    public function index()
    {
        $biens = Bien::latest()->get();

        return view('page.biens.index', compact('biens'));
    }

    // Formulaire d'ajout
    public function create()
    {
        return view('page.biens.formModal');
    }

    // Enregistrer un bien
    public function store(Request $request)
    {
        $request->validate([
            'titre' => 'required',
            'description' => 'required',
            'prix' => 'required|integer',
            'type' => 'required',
            'statut' => 'required',
            'nombre_chambre' => 'required|integer',
            'nombre_sallebain' => 'required|integer',
            'image' => 'nullable|image|mimes:jpg,jpeg,png|max:2048'
        ]);

        $imagePath = null;

        if ($request->hasFile('image')) {
            $imagePath = $request->file('image')->store('biens', 'public');
        }

        Bien::create([
            'titre' => $request->titre,
            'description' => $request->description,
            'prix' => $request->prix,
            'type' => $request->type,
            'statut' => $request->statut,
            'nombre_chambre' => $request->nombre_chambre,
            'nombre_sallebain' => $request->nombre_sallebain,
            'image' => $imagePath,
        ]);

        return redirect()
            ->route('biens.index')
            ->with('success', 'Bien ajouté avec succès.');
    }

    // Formulaire de modification
    public function edit($id)
    {
        $bien = Bien::findOrFail($id);

        return view('page.biens.formModal', compact('bien'));
    }

    // Mise à jour
    public function update(Request $request, $id)
    {
        $bien = Bien::findOrFail($id);

        $request->validate([
            'titre' => 'required',
            'description' => 'required',
            'prix' => 'required|integer',
            'type' => 'required',
            'statut' => 'required',
            'nombre_chambre' => 'required|integer',
            'nombre_sallebain' => 'required|integer',
            'image' => 'nullable|image|mimes:jpg,jpeg,png|max:2048'
        ]);

        if ($request->hasFile('image')) {

            if ($bien->image &&
                Storage::disk('public')->exists($bien->image)) {

                Storage::disk('public')->delete($bien->image);
            }

            $bien->image = $request
                ->file('image')
                ->store('biens', 'public');
        }

        $bien->update([
            'titre' => $request->titre,
            'description' => $request->description,
            'prix' => $request->prix,
            'type' => $request->type,
            'statut' => $request->statut,
            'nombre_chambre' => $request->nombre_chambre,
            'nombre_sallebain' => $request->nombre_sallebain,
        ]);

        $bien->save();

        return redirect()
            ->route('biens.index')
            ->with('success', 'Bien modifié avec succès.');
    }

    // Suppression
    public function destroy($id)
    {
        $bien = Bien::findOrFail($id);

        if (
            $bien->image &&
            Storage::disk('public')->exists($bien->image)
        ) {
            Storage::disk('public')->delete($bien->image);
        }

        $bien->delete();

        return redirect()
            ->route('biens.index')
            ->with('success', 'Bien supprimé avec succès.');
    }
}