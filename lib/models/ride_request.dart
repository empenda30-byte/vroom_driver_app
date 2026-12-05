class RideRequest {
  final int id;
  final String passengerName;
  final String passengerPhone;
  final String pickupLocation;
  final String destination;
  final String vehicleType;
  final String distanceKm;
  final String estimatedFare;
  final String status;

  RideRequest({
    required this.id,
    required this.passengerName,
    required this.passengerPhone,
    required this.pickupLocation,
    required this.destination,
    required this.vehicleType,
    required this.distanceKm,
    required this.estimatedFare,
    required this.status,
  });

  factory RideRequest.fromJson(
    Map<String, dynamic> json,
  ) {
    return RideRequest(
      id: json['id'] ?? 0,
      passengerName: json['passenger_name'] ?? '',
      passengerPhone: json['passenger_phone'] ?? '',
      pickupLocation: json['pickup_location'] ?? '',
      destination: json['destination'] ?? '',
      vehicleType: json['vehicle_type'] ?? '',
      distanceKm: json['distance_km'].toString(),
      estimatedFare: json['estimated_fare'].toString(),
      status: json['status'] ?? '',
    );
  }
}