<?php

namespace App\Http\Controllers;

use App\Models\Visite;
use Illuminate\Http\Request;

class VisiteController extends Controller
{
    public function index(Request $request)
    {
        $visites = Visite::with('bien')
            ->where('user_id', $request->user()->id)
            ->latest()
            ->get();

        return response()->json($visites);
    }

    public function store(Request $request)
    {
        $request->validate([
            'nom' => 'required|string',
            'prenom' => 'required|string',
            'telephone' => 'required|string',
            'bien_id' => 'required|exists:biens,id',
        ]);

        $visite = Visite::create([
            'nom' => $request->nom,
            'prenom' => $request->prenom,
            'telephone' => $request->telephone,
            'bien_id' => $request->bien_id,
            'user_id' => $request->user()->id,
        ]);

        return response()->json([
            'message' => 'Demande de visite enregistrée',
            'data' => $visite
        ], 201);
    }

    public function show(Request $request, $id)
    {
        $visite = Visite::with('bien')
            ->where('user_id', $request->user()->id)
            ->findOrFail($id);

        return response()->json($visite);
    }
}