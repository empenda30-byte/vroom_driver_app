import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import '../services/ride_completion_service.dart';
import '../services/driver_service.dart';
import '../services/session_service.dart';
import '../models/ride_request.dart';
import 'package:intl/intl.dart';

class TripSummaryScreen extends StatelessWidget {
  final RideRequest ride;

  const TripSummaryScreen({
    super.key,
    required this.ride,
  });

  @override
  Widget build(BuildContext context) {
    final double fare =
        double.tryParse(ride.estimatedFare) ?? 0;

    final double commission = fare * 0.20;
    final double earnings = fare * 0.80;

final NumberFormat currencyFormat =
    NumberFormat('#,##0.00');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Summary'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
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
                  leading: const Icon(Icons.route),
                  title: const Text('Distance Travelled'),
                  subtitle: Text(
                    '${ride.distanceKm} km',
                  ),
                ),
              ),

              const Card(
                child: ListTile(
                  leading: Icon(Icons.timer),
                  title: Text('Trip Duration'),
                  subtitle: Text('15 Minutes'),
                ),
              ),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.payments),
                  title: const Text('Total Fare'),
                  subtitle: Text(
                    'TZS ${currencyFormat.format(fare)}',
                  ),
                ),
              ),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.percent),
                  title: const Text(
                    'Platform Commission',
                  ),
                  subtitle: Text(
                    'TZS ${currencyFormat.format(commission)}',
                  ),
                ),
              ),

              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.account_balance_wallet,
                  ),
                  title: const Text(
                    'Driver Earnings',
                  ),
                  subtitle: Text(
                    'TZS ${currencyFormat.format(earnings)}',
                  ),
                ),
              ),

              const Card(
                child: ListTile(
                  leading: Icon(Icons.money),
                  title: Text('Payment Method'),
                  subtitle: Text('Cash'),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: () async {
                    final service =
                        RideCompletionService();

                    final success =
                        await service.completeRide(
                      ride.id,
                    );

                    if (success) {
                      await DriverService()
    .updateDriverStatus(
  SessionService.driverId!,
  'AVAILABLE',
);

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Payment Completed Successfully',
                          ),
                          duration: Duration(seconds: 2),
                        ),
                      );

                      Future.delayed(
                        const Duration(seconds: 2),
                        () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const DriverDashboard(),
                            ),
                            (route) => false,
                          );
                        },
                      );
                    } else {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Failed To Update Ride',
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'COMPLETE PAYMENT',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}