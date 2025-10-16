import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/wallet.dart';

class WalletService {
  static const String baseUrl = 'http://localhost:8080/api';

  Future<Wallet> getWallet(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId/wallet'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Wallet.fromJson(data);
      } else {
        throw Exception('Wallet bilgileri alınamadı: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Wallet bilgileri alınırken hata oluştu: $e');
    }
  }
}
