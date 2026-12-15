import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/driver.dart';

class MapScreen extends StatefulWidget {
  final Driver driver;

  const MapScreen({
    super.key,
    required this.driver,
  });

  @override
  State<MapScreen> createState() =>
      _MapScreenState();
}

class _MapScreenState
    extends State<MapScreen> {

  late GoogleMapController
      mapController;

  @override
  Widget build(BuildContext context) {

    final double latitude =
        double.tryParse(
          widget.driver.currentLatitude,
        ) ??
        0;

    final double longitude =
        double.tryParse(
          widget.driver.currentLongitude,
        ) ??
        0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Driver Location',
        ),
      ),
      body: GoogleMap(
        initialCameraPosition:
            CameraPosition(
          target: LatLng(
            latitude,
            longitude,
          ),
          zoom: 15,
        ),
        markers: {
          Marker(
            markerId:
                const MarkerId(
              'driver',
            ),
            position: LatLng(
              latitude,
              longitude,
            ),
            infoWindow:
                const InfoWindow(
              title:
                  'Driver Location',
            ),
          ),
        },
        onMapCreated: (controller) {
          mapController =
              controller;
        },
      ),
    );
  }
}