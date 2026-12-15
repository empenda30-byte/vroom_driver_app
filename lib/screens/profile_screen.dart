import 'package:flutter/material.dart';
import '../models/driver.dart';
import '../services/driver_service.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final DriverService _driverService = DriverService();

  Driver? driver;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDriver();
  }

  Future<void> loadDriver() async {
    final result = await _driverService.getDriver();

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
            'Failed to load profile information',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.grey,
              child: Icon(
                Icons.person,
                size: 70,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              driver!.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.phone),
                title: const Text('Phone Number'),
                subtitle: Text(driver!.phoneNumber),
              ),
            ),

Card(
  child: ListTile(
    leading: const Icon(Icons.email),
    title: const Text('Email'),
    subtitle: Text(driver!.email),
  ),
),


            const Card(
              child: ListTile(
                leading: Icon(Icons.star),
                title: Text('Driver Rating'),
                subtitle: Text('⭐ 4.8'),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.credit_card),
                title: const Text('License Number'),
                subtitle: Text(driver!.licenseNumber),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.directions_car),
                title: const Text('Vehicle Type'),
                subtitle: Text(driver!.vehicleType),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.palette),
                title: const Text('Vehicle Color'),
                subtitle: Text(driver!.vehicleColor),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.confirmation_number),
                title: const Text('Registration Number'),
                subtitle: Text(driver!.vehicleNumber),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.verified_user),
                title: const Text('Driver Status'),
                subtitle: Text(driver!.status),
              ),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_car,
                    size: 80,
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

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                onPressed: () async {

  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const EditProfileScreen(),
    ),
  );

  await loadDriver();

},
                child: const Text(
                  'EDIT PROFILE',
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