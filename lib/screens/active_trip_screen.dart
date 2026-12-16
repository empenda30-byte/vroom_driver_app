import 'package:flutter/material.dart';
import 'trip_summary_screen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/ride_request.dart';
import '../services/ride_request_service.dart';

class ActiveTripScreen extends StatelessWidget {

  final RideRequest ride;

  const ActiveTripScreen({
    super.key,
    required this.ride,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Trip'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
  child: ListTile(
    leading: const Icon(Icons.person),
    title: const Text('Passenger'),
    subtitle: Text(ride.passengerName),
  ),
),


          Card(
              child: ListTile(
                leading: Icon(Icons.phone),
                title: Text('Phone Number'),
                subtitle: Text(ride.passengerPhone),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.star),
                title: Text('Passenger Rating'),
                subtitle: Text('⭐ 4.8'),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.account_balance_wallet),
                title: Text('Payment Method'),
                subtitle: Text('Cash'),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.location_on),
                title: Text('Pickup Location'),
                subtitle: Text(ride.pickupLocation),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.flag),
                title: Text('Destination'),
                subtitle: Text(ride.destination),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.route),
                title: Text('Distance'),
                subtitle: Text('${ride.distanceKm} km'),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.payments),
                title: Text('Estimated Fare'),
                subtitle: Text('TZS ${ride.estimatedFare}'),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                onPressed: () async {

  final Uri phoneUri = Uri(
    scheme: 'tel',
    path: ride.passengerPhone,
  );

  await launchUrl(phoneUri);

},

                icon: const Icon(
                  Icons.call,
                  color: Colors.white,
                ),
                label: const Text(
                  'CALL PASSENGER',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: () async {

  final Uri whatsappUri = Uri.parse(
    'https://wa.me/${ride.passengerPhone}',
  );

  await launchUrl(
    whatsappUri,
    mode: LaunchMode.externalApplication,
  );

},
                icon: const Icon(
                  Icons.chat,
                  color: Colors.white,
                ),
                label: const Text(
                  'WHATSAPP PASSENGER',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Arrived At Pickup'),
                    ),
                  );
                },
                child: const Text(
                  'ARRIVED AT PICKUP',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                ),
                onPressed: () async {

  if (ride.status == 'CANCELLED') {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Passenger cancelled this ride',
        ),
      ),
    );

    return;
  }

  final success =
    await RideRequestService()
        .startTrip(ride.id);

if (!success) {

  if (!context.mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        'Ride was cancelled by passenger',
      ),
    ),
  );

  return;
}

  if (!context.mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Trip Started'),
    ),
  );
},
                child: const Text(
                  'START TRIP',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () async {

  final success =
    await RideRequestService()
        .completeTrip(ride.id);

if (!success) {

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        'Ride was cancelled by passenger',
      ),
    ),
  );

  return;
}

  if (!context.mounted) return;

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          TripSummaryScreen(
        ride: ride,
      ),
    ),
  );
},
                child: const Text(
                  'END TRIP',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}