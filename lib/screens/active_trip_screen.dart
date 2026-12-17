import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/ride_request.dart';
import '../services/ride_request_service.dart';

import 'trip_summary_screen.dart';

class ActiveTripScreen extends StatefulWidget {
  final RideRequest ride;

  const ActiveTripScreen({
    super.key,
    required this.ride,
  });

  @override
  State<ActiveTripScreen> createState() =>
      _ActiveTripScreenState();
}

class _ActiveTripScreenState
    extends State<ActiveTripScreen> {

  final RideRequestService _rideService =
      RideRequestService();

  Timer? _refreshTimer;

  bool _checkingStatus = false;
  bool _actionInProgress = false;
  bool _cancelled = false;
  bool _showingCancellation = false;

  late String currentStatus;

  RideRequest get ride => widget.ride;

  @override
  void initState() {
    super.initState();

    currentStatus = ride.status;

    // Check immediately.
    checkRideStatus();

    // Check every 5 seconds afterward.
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 5),
      (timer) {
        checkRideStatus();
      },
    );
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> checkRideStatus() async {

    if (_checkingStatus ||
        _cancelled ||
        _actionInProgress) {
      return;
    }

    _checkingStatus = true;

    try {
      final rides =
          await _rideService.getRideRequests();

      if (!mounted) return;

      // Find the specific ride being viewed.
      RideRequest? latestRide;

      for (final item in rides) {
        if (item.id == ride.id) {
          latestRide = item;
          break;
        }
      }

      // No reliable result:
      // do not assume the ride was cancelled.
      if (latestRide == null) return;

      if (latestRide.status == 'CANCELLED') {
        await handleCancellation();
        return;
      }

      if (currentStatus != latestRide.status) {
        setState(() {
          currentStatus = latestRide!.status;
        });
      }

    } catch (e) {
      debugPrint('Ride status check error: $e');
    } finally {
      _checkingStatus = false;
    }
  }

  Future<void> handleCancellation() async {

    if (!mounted ||
        _showingCancellation ||
        _cancelled) {
      return;
    }

    _cancelled = true;
    _showingCancellation = true;

    _refreshTimer?.cancel();

    setState(() {
      currentStatus = 'CANCELLED';
    });

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(
                Icons.cancel,
                color: Colors.red,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Ride Cancelled',
                ),
              ),
            ],
          ),

          content: const Text(
            'Passenger cancelled this ride. '
            'You are now available to receive '
            'another ride request.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    // Close Active Trip and return to the
    // previous screen.
    Navigator.pop(context);
  }

  Future<void> startTrip() async {

    if (_cancelled || _actionInProgress) return;

    _actionInProgress = true;

    final success =
        await _rideService.startTrip(ride.id);

    _actionInProgress = false;

    if (!mounted) return;

    if (!success) {

      // Refresh the status to find the reason.
      await checkRideStatus();

      if (!mounted || _cancelled) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to start trip. '
            'Please check your connection or ride status.',
          ),
        ),
      );

      return;
    }

    setState(() {
      currentStatus = 'STARTED';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Trip Started'),
      ),
    );
  }

  Future<void> completeTrip() async {

    if (_cancelled || _actionInProgress) return;

    _actionInProgress = true;

    final success =
        await _rideService.completeTrip(ride.id);

    _actionInProgress = false;

    if (!mounted) return;

    if (!success) {

      await checkRideStatus();

      if (!mounted || _cancelled) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to complete trip. '
            'Please check your connection or ride status.',
          ),
        ),
      );

      return;
    }

    _refreshTimer?.cancel();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            TripSummaryScreen(
          ride: ride,
        ),
      ),
    );
  }

  Future<void> callPassenger() async {

    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: ride.passengerPhone,
    );

    await launchUrl(phoneUri);
  }

  Future<void> whatsappPassenger() async {

    final phone = ride.passengerPhone
        .replaceAll(RegExp(r'[^0-9]'), '');

    final Uri whatsappUri =
        Uri.parse('https://wa.me/$phone');

    await launchUrl(
      whatsappUri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {

    final bool actionsEnabled =
        !_cancelled && !_actionInProgress;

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
                leading: const Icon(Icons.phone),
                title: const Text('Phone Number'),
                subtitle: Text(ride.passengerPhone),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.star),
                title: Text('Passenger Rating'),
                subtitle: Text('⭐ 4.8'),
              ),
            ),

            const Card(
              child: ListTile(
                leading:
                    Icon(Icons.account_balance_wallet),
                title: Text('Payment Method'),
                subtitle: Text('Cash'),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text('Pickup Location'),
                subtitle: Text(ride.pickupLocation),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.flag),
                title: const Text('Destination'),
                subtitle: Text(ride.destination),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.route),
                title: const Text('Distance'),
                subtitle: Text('${ride.distanceKm} km'),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.payments),
                title: const Text('Estimated Fare'),
                subtitle: Text(
                  'TZS ${ride.estimatedFare}',
                ),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Ride Status'),
                subtitle: Text(currentStatus),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed:
                    actionsEnabled ? callPassenger : null,
                icon: const Icon(Icons.call),
                label: const Text('CALL PASSENGER'),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                onPressed: actionsEnabled
                    ? whatsappPassenger
                    : null,
                icon: const Icon(Icons.chat),
                label: const Text('WHATSAPP PASSENGER'),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                ),
                onPressed: actionsEnabled
                    ? () {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Arrived At Pickup',
                            ),
                          ),
                        );
                      }
                    : null,
                child: const Text('ARRIVED AT PICKUP'),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                onPressed: actionsEnabled &&
                        currentStatus != 'STARTED' &&
                        currentStatus != 'COMPLETED'
                    ? startTrip
                    : null,
                child: const Text('START TRIP'),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: actionsEnabled &&
                        currentStatus == 'STARTED'
                    ? completeTrip
                    : null,
                child: const Text('END TRIP'),
              ),
            ),

          ],
        ),
      ),
    );
  }
}