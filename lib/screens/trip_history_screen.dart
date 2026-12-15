import 'package:flutter/material.dart';

import '../models/trip_history.dart';
import '../services/trip_history_service.dart';
import '../services/session_service.dart';

class TripHistoryScreen extends StatefulWidget {
  const TripHistoryScreen({super.key});

  @override
  State<TripHistoryScreen> createState() =>
      _TripHistoryScreenState();
}

class _TripHistoryScreenState
    extends State<TripHistoryScreen> {

  final TripHistoryService _service =
      TripHistoryService();

  List<TripHistory> trips = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTrips();
  }

  Future<void> loadTrips() async {

  final result =
      await _service.getTrips();

  final filteredTrips =
      result.where((trip) {

    return trip.driverName ==
        SessionService.driverName;

  }).toList();

  filteredTrips.sort(
    (a, b) =>
        b.tripId.compareTo(
          a.tripId,
        ),
  );

  setState(() {
    trips = filteredTrips;
    isLoading = false;
  });
}

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const Scaffold(
        body: Center(
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Trip History'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: trips.length,
        itemBuilder: (context, index) {

          final trip = trips[index];

          return Card(
            margin:
                const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(
                Icons.history,
                color: Colors.green,
              ),

              title:
                  Text(trip.userName),

              subtitle: Text(
                'Trip ID: ${trip.tripId}\n'
                'Date: ${trip.date}',
              ),

              trailing: Text(
                trip.status,
              ),
            ),
          );
        },
      ),
    );
  }
}