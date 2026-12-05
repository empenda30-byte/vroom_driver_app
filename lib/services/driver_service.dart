import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/driver.dart';

class DriverService {

  static const String baseUrl =
      'http://127.0.0.1:8000/api/drivers/';

  Future<Driver?> getDriver() async {

    try {

      final response =
          await http.get(
        Uri.parse('${baseUrl}2/'),
      );

      if (response.statusCode == 200) {

        final data =
            jsonDecode(response.body);

        return Driver.fromJson(data);
      }

      return null;

    } catch (e) {

      print(e);
      return null;
    }
  }

  Future<bool> updateDriverStatus(
  int driverId,
  String status,
) async {

  try {

    final response = await http.patch(
      Uri.parse(
        '$baseUrl$driverId/',
      ),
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

    print(e);
    return false;
  }
}

Future<bool> updateDriverLocation(
  int driverId,
  double latitude,
  double longitude,
) async {

  try {

    final response = await http.patch(
      Uri.parse(
        '$baseUrl$driverId/',
      ),
      headers: {
        'Content-Type':
            'application/json',
      },
      body: jsonEncode({
        'current_latitude': latitude,
        'current_longitude': longitude,
      }),
    );

    return response.statusCode == 200;

  } catch (e) {

    print(e);
    return false;
  }
}

}