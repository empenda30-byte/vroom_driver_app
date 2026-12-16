import 'dart:convert';

import 'package:http/http.dart' as http;

class DriverReviewsService {
  static const String baseUrl =
      'http://127.0.0.1:8000/api/driver-reviews/';

  Future<List<dynamic>> getReviews(
    String driverName,
  ) async {
    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: {
          'driver_name': driverName,
        },
      );

      print('Fetching driver reviews for: $driverName');
      print('Reviews URL: $uri');

      final response = await http.get(uri);

      print(
        'Reviews Status Code: ${response.statusCode}',
      );

      print(
        'Reviews Response: ${response.body}',
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data is List) {
          print('Reviews received: ${data.length}');
          return data;
        }
      }

      return [];
    } catch (e) {
      print('Driver Reviews Error: $e');
      return [];
    }
  }
}