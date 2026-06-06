import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/biens.dart';

class BienService {

  static const String baseUrl =
      "http://localhost:8000/api";

  Future<List<Bien>> getBiens() async {

    final response =
    await http.get(Uri.parse('$baseUrl/biens'));

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((e) => Bien.fromJson(e))
          .toList();
    }

    throw Exception("Erreur chargement biens");
  }

  Future<Bien> getBienById(String id) async {

    final response =
    await http.get(Uri.parse('$baseUrl/biens/$id'));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return Bien.fromJson(data);
    }

    if (response.statusCode == 404) {
      throw Exception("Bien introuvable");
    }

    throw Exception("Erreur chargement du bien");
  }
}