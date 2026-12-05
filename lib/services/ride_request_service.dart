import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/ride_request.dart';

class RideRequestService {
  static const String baseUrl =
      'http://127.0.0.1:8000/api/riderequests/';

  Future<List<RideRequest>> getRideRequests() async {
    try {
      final response =
          await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List data =
            jsonDecode(response.body);

        return data
            .map(
              (item) =>
                  RideRequest.fromJson(item),
            )
            .toList();
      }

      return [];
    } catch (e) {
      print(e);
      return [];
    }
  }
}