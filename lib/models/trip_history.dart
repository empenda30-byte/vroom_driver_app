class TripHistory {
  final int tripId;
  final String driverName;
  final String userName;
  final String status;
  final String date;

  TripHistory({
    required this.tripId,
    required this.driverName,
    required this.userName,
    required this.status,
    required this.date,
  });

  factory TripHistory.fromJson(
    Map<String, dynamic> json,
  ) {
    return TripHistory(
      tripId: json['trip_id'] ?? 0,
      driverName: json['driver_name'] ?? '',
      userName: json['user_name'] ?? '',
      status: json['status'] ?? '',
      date: json['date'] ?? '',
    );
  }
}