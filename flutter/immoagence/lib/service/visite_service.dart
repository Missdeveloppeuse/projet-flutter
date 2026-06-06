import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/visite.dart';

class VisiteService {

  static const String baseUrl =
      "http://localhost:8000/api";

  Future<List<Visite>> getVisites() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.get(
      Uri.parse("$baseUrl/visites"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json"
      },
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((e) => Visite.fromJson(e))
          .toList();
    }

    throw Exception("Erreur visites");
  }

  Future<void> createVisite({
    required String nom,
    required String prenom,
    required String telephone,
    required int bienId,
  }) async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.post(
      Uri.parse("$baseUrl/visites"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json"
      },
      body: {
        "nom": nom,
        "prenom": prenom,
        "telephone": telephone,
        "bien_id": bienId.toString(),
      },
    );

    if (response.statusCode != 201) {
      throw Exception("Erreur visite");
    }
  }
}