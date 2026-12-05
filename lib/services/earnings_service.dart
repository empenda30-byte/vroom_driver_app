import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;

import '../models/earnings.dart';

class EarningsService {
  static const String baseUrl =
      'http://127.0.0.1:8000/api/earnings/';

  Future<List<Earnings>> getEarnings() async {
    try {
      final response =
          await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List data =
            jsonDecode(response.body);

        return data
            .map(
              (item) => Earnings.fromJson(item),
            )
            .toList();
      }

      return [];
    } catch (e) {
      log(e.toString());
      return [];
    }
  }
}