import 'dart:convert';
import 'package:http/http.dart' as http;

class RideCompletionService {

  static const String baseUrl =
      'http://127.0.0.1:8000/api/riderequests/';

  Future<bool> completeRide(int rideId) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl$rideId/'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'status': 'COMPLETED',
        }),
      );

print(
  'COMPLETE RIDE STATUS CODE: ${response.statusCode}',
);

print(
  'COMPLETE RIDE RESPONSE: ${response.body}',
);

      return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }
}