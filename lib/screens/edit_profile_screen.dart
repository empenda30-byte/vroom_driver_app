import 'package:flutter/material.dart';
import '../services/driver_service.dart';
import '../services/session_service.dart';
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  final DriverService _driverService =
      DriverService();

  bool isLoading = true;

  final TextEditingController
      phoneController =
          TextEditingController();

  final TextEditingController
      vehicleColorController =
          TextEditingController();

  final TextEditingController
      vehicleNumberController =
          TextEditingController();

@override
void initState() {
  super.initState();
  loadDriver();
}

Future<void> loadDriver() async {

  final driver =
      await _driverService.getDriver();

  if (driver == null) return;

  phoneController.text =
      driver.phoneNumber;

  vehicleColorController.text =
      driver.vehicleColor;

  vehicleNumberController.text =
      driver.vehicleNumber;

  if (!mounted) return;

  setState(() {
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

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Profile',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller:
                  phoneController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Phone Number',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  vehicleColorController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Vehicle Color',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  vehicleNumberController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Vehicle Number',
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
  onPressed: () async {

    final success =
        await _driverService
            .updateDriverProfile(
      driverId:
          SessionService.driverId!,
      phoneNumber:
          phoneController.text.trim(),
      vehicleColor:
          vehicleColorController.text.trim(),
      vehicleNumber:
          vehicleNumberController.text.trim(),
    );

    if (!mounted) return;

    if (success) {

  ScaffoldMessenger.of(context)
      .showSnackBar(
    const SnackBar(
      content: Text(
        'Profile updated successfully',
      ),
    ),
  );

  Navigator.pop(context);

} else {

  ScaffoldMessenger.of(context)
      .showSnackBar(
    const SnackBar(
      content: Text(
        'Failed to update profile',
      ),
    ),
  );
}
  },
  child: const Text(
    'SAVE CHANGES',
  ),
),
            ),
          ],
        ),
      ),
    );
  }
}