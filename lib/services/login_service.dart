import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginService {

  static const String loginUrl =
      'http://127.0.0.1:8000/api/driver-login/';

  Future<Map<String, dynamic>> login({
    required String phoneNumber,
    required String password,
  }) async {

    try {

      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'phone_number': phoneNumber,
          'password': password,
        }),
      );

      return jsonDecode(response.body);

    } catch (e) {

      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }
}