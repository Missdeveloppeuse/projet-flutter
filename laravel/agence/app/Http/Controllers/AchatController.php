<?php

namespace App\Http\Controllers;

use App\Models\Achat;
use Illuminate\Http\Request;

class AchatController extends Controller
{
    // Liste des achats de l'utilisateur connecté
    public function index(Request $request)
    {
        $achats = Achat::with('bien')
            ->where('user_id', $request->user()->id)
            ->latest()
            ->get();

        return response()->json($achats);
    }

    // Créer une demande d'achat
    public function store(Request $request)
    {
        $request->validate([
            'nom' => 'required|string',
            'prenom' => 'required|string',
            'telephone' => 'required|string',
            'bien_id' => 'required|exists:biens,id',
        ]);

        $achat = Achat::create([
            'nom' => $request->nom,
            'prenom' => $request->prenom,
            'telephone' => $request->telephone,
            'bien_id' => $request->bien_id,
            'user_id' => $request->user()->id,
        ]);

        return response()->json([
            'message' => 'Demande d\'achat enregistrée',
            'data' => $achat
        ], 201);
    }

    // Détail d'un achat appartenant à l'utilisateur
    public function show(Request $request, $id)
    {
        $achat = Achat::with('bien')
            ->where('user_id', $request->user()->id)
            ->findOrFail($id);

        return response()->json($achat);
    }
}