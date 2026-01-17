import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // GANTI sesuai device
  // Emulator:
  // static const String baseUrl = "http://10.0.2.2:8000/chat";

  // HP fisik :
  static const String baseUrl = "http://192.168.1.6:8000/chat";

  // Laptop
  // static const String baseUrl = "http://127.0.0.1:8000/chat";

  static Future<Map<String, dynamic>> sendMessage(String message) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"message": message}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal menghubungi backend");
    }
  }
}