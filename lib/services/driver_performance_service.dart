import 'dart:convert';
import 'package:http/http.dart' as http;

class DriverPerformanceService {
  static const String baseUrl =
      'http://127.0.0.1:8000/api/driver-performance/';

  Future<Map<String, dynamic>?> getPerformance(
    String driverName,
  ) async {
    try {
      final response = await http.get(
        Uri.parse(
          '${baseUrl}?driver_name=$driverName',
        ),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return null;
    } catch (e) {
      return null;
    }
  }
}