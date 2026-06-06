<?php

namespace App\Http\Controllers;

use App\Models\Location;
use Illuminate\Http\Request;

class LocationController extends Controller
{
    public function index(Request $request)
    {
        $locations = Location::with('bien')
            ->where('user_id', $request->user()->id)
            ->latest()
            ->get();

        return response()->json($locations);
    }

    public function store(Request $request)
    {
        $request->validate([
            'nom' => 'required|string',
            'prenom' => 'required|string',
            'telephone' => 'required|string',
            'bien_id' => 'required|exists:biens,id',
        ]);

        $location = Location::create([
            'nom' => $request->nom,
            'prenom' => $request->prenom,
            'telephone' => $request->telephone,
            'bien_id' => $request->bien_id,
            'user_id' => $request->user()->id,
        ]);

        return response()->json([
            'message' => 'Demande de location enregistrée',
            'data' => $location
        ], 201);
    }

    public function show(Request $request, $id)
    {
        $location = Location::with('bien')
            ->where('user_id', $request->user()->id)
            ->findOrFail($id);

        return response()->json($location);
    }
}