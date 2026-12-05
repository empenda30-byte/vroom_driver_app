import 'dart:convert';
import 'package:http/http.dart' as http;

class DriverStatusService {

  static const String baseUrl =
      'http://127.0.0.1:8000/api/drivers/1/';

  Future<bool> updateStatus(
      String status) async {

    try {

      final response = await http.patch(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type':
              'application/json',
        },
        body: jsonEncode({
          'status': status,
        }),
      );

      return response.statusCode == 200;

    } catch (e) {
      return false;
    }
  }
}