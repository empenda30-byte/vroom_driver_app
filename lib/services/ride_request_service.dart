import 'session_service.dart';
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
              (item) => RideRequest.fromJson(item),
            )
            .toList();
      }

      return [];
    } catch (e) {
      print(e);
      return [];
    }
  }

Future<RideRequest?> getActiveRide() async {
  try {

    final rides =
        await getRideRequests();

    final activeRides = rides.where(
      (ride) =>
          ride.assignedDriver ==
              SessionService.driverId &&
          (
            ride.status == 'ACCEPTED' ||
            ride.status == 'STARTED'
          ),
    ).toList();

    if (activeRides.isEmpty) {
      return null;
    }

    activeRides.sort(
      (a, b) =>
          b.id.compareTo(a.id),
    );

    return activeRides.first;

  } catch (e) {

    print(e);
    return null;
  }
}

  Future<bool> acceptRide(int rideId) async {
  try {
    final response = await http.patch(
      Uri.parse('$baseUrl$rideId/'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'status': 'ACCEPTED',
        'assigned_driver': SessionService.driverId,
      }),
    );

    print(response.body);

    if (response.statusCode != 200) {
  print(response.body);
}

return response.statusCode == 200;
  } catch (e) {
    print(e);
    return false;
  }
}

  Future<bool> rejectRide(int rideId) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl$rideId/'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
  'status': 'CANCELLED',
}),
      );

      if (response.statusCode != 200) {
  print(response.body);
}

return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> startTrip(int rideId) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl$rideId/'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'status': 'STARTED',
        }),
      );

      if (response.statusCode != 200) {
  print(response.body);
}

return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> completeTrip(int rideId) async {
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

      if (response.statusCode != 200) {
  print(response.body);
}

return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }
}