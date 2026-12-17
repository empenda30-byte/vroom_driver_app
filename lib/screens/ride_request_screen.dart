import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import '../models/ride_request.dart';
import '../models/driver.dart';
import '../services/ride_request_service.dart';
import 'active_trip_screen.dart';
import '../services/driver_service.dart';


class RideRequestScreen extends StatefulWidget {
  const RideRequestScreen({super.key});

  @override
  State<RideRequestScreen> createState() =>
      _RideRequestScreenState();
}

class _RideRequestScreenState
    extends State<RideRequestScreen> {

final NumberFormat currencyFormat =
    NumberFormat('#,##0.00');

  final RideRequestService _service =
      RideRequestService();

  List<RideRequest> requests = [];

Driver? driver;

  bool isLoading = true;

Timer? _refreshTimer;

  @override
void initState() {
  super.initState();

  loadDriver().then((_) {
  loadRequests();
});

  _refreshTimer = Timer.periodic(
    const Duration(seconds: 5),
    (timer) {
      loadRequests();
      loadDriver();
    },
  );
}

@override
void dispose() {
  _refreshTimer?.cancel();
  super.dispose();
}

  Future<void> loadRequests() async {

if (driver == null) {
  return;
}

  final result =
      await _service.getRideRequests();


  if (!mounted) return;

  setState(() {
  requests = result.where(
    (ride) =>
        ride.status == 'PENDING',
  ).toList();

  isLoading = false;
});
}

Future<void> loadDriver() async {

  final result =
      await DriverService()
          .getDriver();

  if (!mounted) return;

  setState(() {
    driver = result;
  });
}

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

if (driver != null &&
    (driver!.status == 'BUSY' ||
     driver!.status == 'OFFLINE')) {

  return Scaffold(
    appBar: AppBar(
      title: const Text(
        'Ride Requests',
      ),
    ),
    body: Center(
  child: Text(
    driver!.status == 'BUSY'
        ? 'Driver is currently busy'
        : 'Driver is offline',
  ),
),
  );
}

    if (requests.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Ride Requests',
          ),
        ),
        body: const Center(
          child: Text(
            'No Ride Requests Available',
          ),
        ),
      );
    }

    final ride = requests.last;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ride Request',
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
  onRefresh: () async {
  await loadRequests();
  await loadDriver();
},
  child: SingleChildScrollView(
  physics: const AlwaysScrollableScrollPhysics(),
    child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text(
  'New Ride Request',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 10),

Text(
  'Ride ID: ${ride.id}',
  style: const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
),

const SizedBox(height: 20),

                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text('Passenger'),
                    subtitle: Text(
                      ride.passengerName,
                    ),
                  ),

                  ListTile(
                    leading: const Icon(Icons.phone),
                    title: const Text('Phone Number'),
                    subtitle: Text(
                      ride.passengerPhone,
                    ),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.location_on,
                    ),
                    title: const Text(
                      'Pickup Location',
                    ),
                    subtitle: Text(
                      ride.pickupLocation,
                    ),
                  ),

                  ListTile(
                    leading: const Icon(Icons.flag),
                    title: const Text(
                      'Destination',
                    ),
                    subtitle: Text(
                      ride.destination,
                    ),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.directions_car,
                    ),
                    title: const Text(
                      'Vehicle Type',
                    ),
                    subtitle: Text(
                      ride.vehicleType,
                    ),
                  ),

                  ListTile(
                    leading: const Icon(Icons.route),
                    title: const Text('Distance'),
                    subtitle: Text(
                      '${ride.distanceKm} km',
                    ),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.payments,
                    ),
                    title: const Text(
                      'Estimated Fare',
                    ),
                    subtitle: Text(
                      'TZS ${currencyFormat.format(
  double.tryParse(
    ride.estimatedFare,
  ) ?? 0
)}',
                    ),
                  ),

                  ListTile(
                    leading: const Icon(Icons.info),
                    title: const Text('Status'),
                    subtitle: Text(
                      ride.status,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [

                      Expanded(
                        child: ElevatedButton(
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.red,
                          ),
                          onPressed: () async {

  final success =
      await _service.rejectRide(
    ride.id,
  );

  if (!success) return;

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text(
      'Ride Request Rejected',
    ),
  ),
);

await loadRequests();

},
                          child: const Text(
                            'REJECT',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.green,
                          ),
                          onPressed: () async {

  final success =
      await _service.acceptRide(
    ride.id,
  );

  if (!success) return;

await loadDriver();

  if (!context.mounted) return;

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          ActiveTripScreen(
        ride: ride,
      ),
    ),
  );
},
                              
                          child: const Text(
                            'ACCEPT',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
  ),
      ),
    );
  }
}