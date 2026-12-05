import 'package:flutter/material.dart';
import '../models/driver.dart';
import '../services/driver_service.dart';

class VehicleInformationScreen extends StatefulWidget {
  const VehicleInformationScreen({super.key});

  @override
  State<VehicleInformationScreen> createState() =>
      _VehicleInformationScreenState();
}

class _VehicleInformationScreenState
    extends State<VehicleInformationScreen> {

  final DriverService _driverService =
      DriverService();

  Driver? driver;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDriver();
  }

  Future<void> loadDriver() async {
    final result =
        await _driverService.getDriver();

    setState(() {
      driver = result;
      isLoading = false;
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

    if (driver == null) {
      return const Scaffold(
        body: Center(
          child: Text(
            'Failed to load vehicle information',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vehicle Information',
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius:
                    BorderRadius.circular(12),
              ),
              child: const Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_car,
                    size: 100,
                    color: Colors.black54,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Vehicle Photo',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.directions_car,
                ),
                title: const Text(
                  'Vehicle Type',
                ),
                subtitle: Text(
                  driver!.vehicleType,
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.palette),
                title: const Text(
                  'Vehicle Color',
                ),
                subtitle: Text(
                  driver!.vehicleColor,
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.confirmation_number,
                ),
                title: const Text(
                  'Registration Number',
                ),
                subtitle: Text(
                  driver!.vehicleNumber,
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.badge),
                title: const Text(
                  'License Number',
                ),
                subtitle: Text(
                  driver!.licenseNumber,
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.verified_user,
                ),
                title: const Text(
                  'Driver Status',
                ),
                subtitle: Text(
                  driver!.status,
                ),
              ),
            ),

            const Card(
              child: ListTile(
                leading:
                    Icon(Icons.calendar_month),
                title: Text(
                  'Year of Manufacture',
                ),
                subtitle: Text('2022'),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.shield),
                title: Text(
                  'Insurance Status',
                ),
                subtitle: Text('Active'),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.verified),
                title: Text(
                  'Vehicle Inspection',
                ),
                subtitle: Text('Passed'),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.blue,
                ),
                onPressed: () {},
                child: const Text(
                  'EDIT VEHICLE INFORMATION',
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