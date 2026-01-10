import 'dart:convert';
import 'package:http/http.dart' as http;

/// Service gọi API backend Django
class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Lưu access token (đơn giản cho demo)
  static String? accessToken;

  /// Header có token
  static Map<String, String> authHeader() {
    return {
      'Content-Type': 'application/json',
      if (accessToken != null)
        'Authorization': 'Bearer $accessToken',
    };
  }

  /// ======================
  /// ĐĂNG KÝ
  /// ======================
  static Future<bool> dangKy({
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    return response.statusCode == 201;
  }

  /// ======================
  /// ĐĂNG NHẬP
  /// ======================
  static Future<bool> dangNhap({
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      accessToken = data['access'];
      return true;
    }

    return false;
  }
}
