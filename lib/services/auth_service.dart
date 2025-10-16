import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/address.dart';

class AuthService {
  User? _currentUser;
  static const String baseUrl = 'http://localhost:8080/api';

  // Mock kullanıcı veritabanı
  final List<Map<String, dynamic>> _users = [
    {
      'id': '1',
      'email': 'test@example.com',
      'password': '123456',
      'name': 'Test User',
      'phone': '+90 555 123 4567',
      'birthDate': '1990-01-01',
    },
  ];

  Future<User> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final userData = _users.firstWhere(
      (user) => user['email'] == email && user['password'] == password,
      orElse: () => throw Exception('Geçersiz email veya şifre'),
    );

    _currentUser = User(
      id: userData['id']! as String,
      email: userData['email']! as String,
      name: userData['name']! as String,
      phone: userData['phone']! as String,
      birthDate: userData['birthDate'] != null
          ? DateTime.parse(userData['birthDate']! as String)
          : null,
    );

    return _currentUser!;
  }

  Future<User> register(String email, String password, String name, String phone, DateTime birthDate) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Check if user already exists
    if (_users.any((user) => user['email'] == email)) {
      throw Exception('Bu email adresi zaten kayıtlı');
    }

    final newUser = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'email': email,
      'password': password,
      'name': name,
      'phone': phone,
      'birthDate': birthDate.toIso8601String(),
    };

    _users.add(newUser);

    _currentUser = User(
      id: newUser['id']! as String,
      email: newUser['email']! as String,
      name: newUser['name']! as String,
      phone: newUser['phone']! as String,
      birthDate: DateTime.parse(newUser['birthDate']! as String),
    );

    return _currentUser!;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }

  User? getCurrentUser() {
    return _currentUser;
  }

  bool isLoggedIn() {
    return _currentUser != null;
  }

  Future<User> updateAddress(String userId, Address address) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/users/$userId/addresses'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(address.toJson()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _currentUser = User.fromJson(data);
        return _currentUser!;
      } else {
        throw Exception('Adres güncellenemedi: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Adres güncellenirken hata oluştu: $e');
    }
  }
}
