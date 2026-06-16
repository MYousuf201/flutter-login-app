import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class AuthService {
  final String baseUrl;

  AuthService({this.baseUrl = 'http://localhost:3000/api'});

  Future<User> login({required String email, required String password}) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/auth/login'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({'email': email, 'password': password}),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return User(
        id: data['id'].toString(),
        fullName: data['fullName'],
        email: data['email'],
        gender: data['gender'],
      );
    } else {
      final data = json.decode(response.body);
      throw Exception(data['error'] ?? 'Login failed');
    }
  }

  Future<User> register({
    required String fullName,
    required String email,
    required String password,
    required String? gender,
  }) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/auth/register'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'fullName': fullName,
            'email': email,
            'password': password,
            'gender': gender,
          }),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 201) {
      final data = json.decode(response.body);
      return User(
        id: data['id'].toString(),
        fullName: data['fullName'],
        email: data['email'],
        gender: data['gender'],
      );
    } else {
      final data = json.decode(response.body);
      throw Exception(data['error'] ?? 'Registration failed');
    }
  }
}
