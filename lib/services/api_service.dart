import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static const String baseUrl =
      'https://69fc90e730ad0a6fd1bfd190.mockapi.io/users';

  static Future<List<dynamic>> fetchUsers() async {

    final response = await http.get(
      Uri.parse(baseUrl),
    );

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal mengambil data');
    }
  }

  static Future<void> addUser({
    required String nama,
    required String email,
    required String pekerjaan,
  }) async {

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'nama': nama,
        'email': email,
        'pekerjaan': pekerjaan,
      }),
    );

    print(response.statusCode);
    print(response.body);
  }
}