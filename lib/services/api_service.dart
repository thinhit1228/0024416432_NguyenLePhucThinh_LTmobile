import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/fact_model.dart';

typedef AuthResult = Map<String, dynamic>;

class ApiService {
  // Bước 1: Gửi yêu cầu GET lấy thông tin ngẫu nhiên
  static Future<String?> getRandomFact() async {
    try {
      final url = Uri.parse('https://catfact.ninja/fact');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final factModel = FactModel.fromJson(data);
        return factModel.fact;
      } else {
        throw Exception('Lỗi máy chủ: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Không thể kết nối internet hoặc lỗi API: $e');
    }
  }

  // Bước 3a: Đăng ký tài khoản bằng POST (reqres.in)
  static Future<AuthResult> registerAPI(
      String name, String email, String password) async {
    try {
      final url = Uri.parse('https://reqres.in/api/register');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final Map<String, dynamic> data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['token'] != null) {
        return {
          'success': true,
          'message': 'Đăng ký thành công!',
          'token': data['token'],
        };
      } else {
        return {
          'success': false,
          'message': data['error'] ?? 'Đăng ký thất bại!',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Lỗi kết nối mạng: $e'};
    }
  }

  // Bước 3b: Đăng nhập tài khoản bằng POST (reqres.in)
  static Future<AuthResult> loginAPI(String email, String password) async {
    try {
      final url = Uri.parse('https://reqres.in/api/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final Map<String, dynamic> data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['token'] != null) {
        return {
          'success': true,
          'message': 'Đăng nhập thành công!',
          'token': data['token'],
        };
      } else {
        return {
          'success': false,
          'message': data['error'] ?? 'Sai email hoặc mật khẩu!',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Lỗi kết nối mạng: $e'};
    }
  }
}