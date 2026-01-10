import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/care_partner.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  /// Token đăng nhập (demo)
  static String? accessToken;

  // =======================
  // ĐĂNG NHẬP
  // =======================
  static Future<bool> dangNhap({
    required String username,
    required String password,
  }) async {
    try {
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
    } catch (_) {
      return false;
    }
  }

  // =======================
  // ĐĂNG KÝ
  // =======================
  static Future<bool> dangKy({
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );
      return response.statusCode == 201;
    } catch (_) {
      return false;
    }
  }

  // =======================
  // LẤY DANH SÁCH CAREPARTNER
  // =======================
  static Future<List<CarePartner>> layDanhSachCarePartner() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/care-partners/'),
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => CarePartner.fromJson(e)).toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  // =======================
  // TẠO BOOKING  ✅ (FIX LỖI)
  // =======================
  static Future<Map<String, dynamic>?> taoBooking({
    required int carePartnerId,
    required DateTime batDau,
    required DateTime ketThuc,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/bookings/tao/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode({
          'care_partner_id': carePartnerId,
          'thoi_gian_bat_dau': batDau.toIso8601String(),
          'thoi_gian_ket_thuc': ketThuc.toIso8601String(),
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      print('Lỗi tạo booking: $e');
      return null;
    }
  }
}
