import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import '../services/login_service.dart';
import '../services/session_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final TextEditingController
      phoneController =
          TextEditingController();

  final TextEditingController
      passwordController =
          TextEditingController();

bool obscurePassword = true;

  bool isLoading = false;

  Future<void> login() async {

  if (phoneController.text.trim().isEmpty ||
      passwordController.text.trim().isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Phone number and password are required',
        ),
      ),
    );

    return;
  }

  setState(() {
    isLoading = true;
  });

  final result =
      await LoginService().login(
    phoneNumber:
        phoneController.text.trim(),
    password:
        passwordController.text.trim(),
  );

    setState(() {
      isLoading = false;
    });

    if (result['success'] == true) {

      SessionService.driverId =
          result['driver_id'];

      SessionService.driverName =
          result['driver_name'];

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const DriverDashboard(),
        ),
      );

    } else {

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            result['message'] ??
                'Login Failed',
          ),
        ),
      );
    }
  }

@override
void dispose() {
  phoneController.dispose();
  passwordController.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vroom Driver',
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.local_taxi,
              size: 100,
              color: Colors.green,
            ),

            const SizedBox(height: 20),

            const Text(
              'Driver Login',
              style: TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller:
                  phoneController,
              decoration:
                  const InputDecoration(
                border:
                    OutlineInputBorder(),
                labelText:
                    'Phone Number',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
  controller: passwordController,
  obscureText: obscurePassword,
  decoration: InputDecoration(
    border: const OutlineInputBorder(),
    labelText: 'Password',
    suffixIcon: IconButton(
      icon: Icon(
        obscurePassword
            ? Icons.visibility
            : Icons.visibility_off,
      ),
      onPressed: () {
        setState(() {
          obscurePassword =
              !obscurePassword;
        });
      },
    ),
  ),
),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    isLoading
                        ? null
                        : login,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                        'LOGIN',
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}