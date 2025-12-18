import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  final String baseUrl = "https://dummyjson.com";

  // LOGIN
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/login"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"username": username, "password": password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {"success": true, "data": data};
      } else {
        return {"success": false, "message": "Sai username hoặc password"};
      }
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }

  // GET CURRENT USER
  Future<Map<String, dynamic>> getCurrentUser() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/users/1"));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {"success": true, "data": data};
      } else {
        return {"success": false, "message": "Không tải được dữ liệu"};
      }
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }

  Future<void> logout() async {
    // Logout giả lập
    return;
  }
}
