class Driver {
  final String name;
  final String phoneNumber;
  final String vehicleType;
  final String vehicleNumber;
  final String vehicleColor;
  final String licenseNumber;
  final String status;

  final String currentLatitude;
  final String currentLongitude;

  Driver({
    required this.name,
    required this.phoneNumber,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.vehicleColor,
    required this.licenseNumber,
    required this.status,
    required this.currentLatitude,
    required this.currentLongitude,
  });

  factory Driver.fromJson(
    Map<String, dynamic> json,
  ) {
    return Driver(
      name: json['name'] ?? '',
      phoneNumber:
          json['phone_number'] ?? '',
      vehicleType:
          json['vehicle_type'] ?? '',
      vehicleNumber:
          json['vehicle_number'] ?? '',
      vehicleColor:
          json['vehicle_color'] ?? '',
      licenseNumber:
          json['license_number'] ?? '',
      status: json['status'] ?? '',

      currentLatitude:
          json['current_latitude']
              ?.toString() ??
          '',

      currentLongitude:
          json['current_longitude']
              ?.toString() ??
          '',
    );
  }
}