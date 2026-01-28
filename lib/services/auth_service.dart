import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // Ganti sesuai IP laptop kamu + folder project
  static const String baseUrl = "http://127.0.0.1/lidiq/api";

  // Fungsi untuk registrasi user
  static Future<bool> register(String nama, String hp, String password) async {
    final url = Uri.parse("$baseUrl/register.php");
    final body = {'nama': nama, 'no_hp': hp, 'password': password};

    print("== REGISTER DEBUG ==");
    print("URL: $url");
    print("BODY: $body");

    try {
      final response = await http.post(url, body: body);
      print("STATUS: ${response.statusCode}");
      print("RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        return result['status'] == true;
      }
    } catch (e) {
      print("REGISTER ERROR: $e");
    }

    return false;
  }

  // Fungsi untuk login user
  static Future<bool> login(String nama, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login.php"),
        body: {'nama': nama, 'password': password},
      );

      print("LOGIN STATUS CODE: ${response.statusCode}");
      print("LOGIN BODY: ${response.body}");

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        return result['status'] == true;
      }
    } catch (e) {
      print("LOGIN ERROR: $e");
    }

    return false;
  }
}
