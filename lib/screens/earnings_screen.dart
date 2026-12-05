import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/earnings.dart';
import '../services/earnings_service.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() =>
      _EarningsScreenState();
}

class _EarningsScreenState
    extends State<EarningsScreen> {

  final EarningsService _service =
      EarningsService();

final NumberFormat currencyFormat =
    NumberFormat('#,##0.00');

  List<Earnings> earnings = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadEarnings();
  }

  Future<void> loadEarnings() async {
    final result =
        await _service.getEarnings();

    setState(() {
      earnings = result;
      isLoading = false;
    });
  }

  double getTotalEarnings() {
    double total = 0;

    for (var item in earnings) {
      total += double.tryParse(item.amount) ?? 0;
    }

    return total;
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Earnings'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Card(
              color: Colors.green.shade100,
              child: ListTile(
                leading: const Icon(
                  Icons.account_balance_wallet,
                ),
                title: const Text(
                  'Total Earnings',
                ),
                subtitle: Text(
  'TZS ${currencyFormat.format(
    getTotalEarnings(),
  )}',
),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: earnings.length,
                itemBuilder: (context, index) {

                  final earning =
                      earnings[index];

                  return Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.payments,
                        color: Colors.green,
                      ),
                      title: Text(
                        earning.driverName,
                      ),
                      subtitle: Text(
                        'Date: ${earning.date}',
                      ),
                      trailing: Text(
  'TZS ${currencyFormat.format(
    double.tryParse(
      earning.amount,
    ) ?? 0,
  )}',
),
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.green,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Withdrawal Request Submitted',
                      ),
                    ),
                  );
                },
                child: const Text(
                  'WITHDRAW EARNINGS',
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
      ),
    );
  }
}