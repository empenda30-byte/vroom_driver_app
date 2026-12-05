import 'dart:async';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../models/driver.dart';
import '../services/driver_service.dart';
import '../services/location_service.dart';
import 'package:geolocator/geolocator.dart';

import '../models/earnings.dart';
import '../services/earnings_service.dart';

import 'earnings_screen.dart';
import 'profile_screen.dart';
import 'ride_request_screen.dart';
import 'trip_history_screen.dart';
import 'vehicle_information_screen.dart';

class DriverDashboard extends StatefulWidget {
  const DriverDashboard({super.key});

  @override
  State<DriverDashboard> createState() => _DriverDashboardState();
}

class _DriverDashboardState extends State<DriverDashboard> {
  bool isOnline = true;

  Driver? driver;

final NumberFormat currencyFormat =
    NumberFormat('#,##0.00');

  final EarningsService _earningsService =
      EarningsService();

final DriverService _driverService =
    DriverService();

final LocationService _locationService =
    LocationService();

  double totalEarnings = 0;
  bool isLoading = true;

Timer? _refreshTimer;

 @override
void initState() {
  super.initState();

  loadEarnings();
  loadDriver();
  updateDriverLocation();

  _refreshTimer = Timer.periodic(
    const Duration(seconds: 10),
    (timer) {
      loadDriver();
      updateDriverLocation();
    },
  );
}

Future<void> updateDriverLocation() async {

  final Position? position =
      await _locationService
          .getCurrentLocation();

  if (position == null) return;

  await _driverService
      .updateDriverLocation(
    2,
    position.latitude,
    position.longitude,
  );
}

  Future<void> loadEarnings() async {
  final List<Earnings> earnings =
      await _earningsService.getEarnings();

  double total = 0;

  for (var item in earnings) {
    total += double.tryParse(
          item.amount,
        ) ??
        0;
  }

  setState(() {
    totalEarnings = total;
    isLoading = false;
  });
}

Future<void> loadDriver() async {

  final result =
      await _driverService.getDriver();

  if (!mounted) return;

  setState(() {
    driver = result;

    isOnline =
        result?.status != 'OFFLINE';
  });
}

@override
void dispose() {
  _refreshTimer?.cancel();
  super.dispose();
}

@override
Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.account_balance_wallet,
                  color: Colors.green,
                ),
                title: const Text(
                  'Today Earnings',
                ),
                subtitle: isLoading
                    ? const Text('Loading...')
                    : Text(
                        'TZS ${currencyFormat.format(totalEarnings)}',
                      ),
              ),
            ),

            const SizedBox(height: 20),

Card(
  child: ListTile(
    leading: Icon(
  driver?.status == 'AVAILABLE'
      ? Icons.check_circle
      : driver?.status == 'BUSY'
          ? Icons.pause_circle
          : Icons.cancel,
  color: driver?.status == 'AVAILABLE'
      ? Colors.green
      : driver?.status == 'BUSY'
          ? Colors.orange
          : Colors.red,
),
    title: const Text(
      'Driver Status',
    ),
    subtitle: Text(
      driver?.status ?? 'Loading...',
    ),
  ),
),

const SizedBox(height: 20),

            SwitchListTile(
              value: isOnline,
              activeThumbColor: Colors.white,
              activeTrackColor: Colors.green,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.red,
              onChanged: (value) async {

  final newStatus =
      value
          ? 'AVAILABLE'
          : 'OFFLINE';

  final success =
      await _driverService
          .updateDriverStatus(
    2,
    newStatus,
  );

  if (success) {

    setState(() {
      isOnline = value;
    });

    await loadDriver();
  }
},
              title: Text(
                isOnline
                    ? '🟢 Online - Accepting Rides'
                    : '🔴 Offline',
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.local_taxi,
                  color: Colors.blue,
                ),
                title: const Text(
                  'Ride Requests',
                ),
                subtitle: const Text(
                  'Tap to view request',
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const RideRequestScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.account_balance_wallet,
                  color: Colors.green,
                ),
                title: const Text('Earnings'),
                subtitle: const Text(
                  'View earnings summary',
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const EarningsScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.person,
                  color: Colors.orange,
                ),
                title: const Text('Profile'),
                subtitle: const Text(
                  'View driver profile',
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ProfileScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.history,
                  color: Colors.purple,
                ),
                title: const Text(
                  'Trip History',
                ),
                subtitle: const Text(
                  'View completed trips',
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const TripHistoryScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.directions_car,
                  color: Colors.teal,
                ),
                title: const Text(
                  'Vehicle Information',
                ),
                subtitle: const Text(
                  'View vehicle details',
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const VehicleInformationScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}