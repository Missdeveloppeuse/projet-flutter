import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthUserService {

  final String baseUrl = "http://localhost:8000/api";

  // REGISTER
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {

    final response = await http.post(
      Uri.parse('$baseUrl/user/register'),
      headers: {
        'Accept': 'application/json',
      },
      body: {
        'name': name,
        'email': email,
        'password': password,
      },
    );

    return jsonDecode(response.body);
  }

  // LOGIN
  Future<bool> login({
    required String email,
    required String password,
  }) async {

    final response = await http.post(
      Uri.parse('$baseUrl/user/login'),
      headers: {
        'Accept': 'application/json',
      },
      body: {
        'email': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      SharedPreferences prefs =
      await SharedPreferences.getInstance();

      await prefs.setString('token', data['token']);

      return true;
    }

    return false;
  }

  // LOGOUT
  Future<void> logout() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString('token');

    await http.post(
      Uri.parse('$baseUrl/user/logout'),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    await prefs.remove('token');
  }

  // CHECK LOGIN
  Future<bool> isLoggedIn() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    return prefs.getString('token') != null;
  }
}