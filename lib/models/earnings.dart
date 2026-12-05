class Earnings {
  final String driverName;
  final String amount;
  final String date;

  Earnings({
    required this.driverName,
    required this.amount,
    required this.date,
  });

  factory Earnings.fromJson(Map<String, dynamic> json) {
    return Earnings(
      driverName: json['driver_name'] ?? '',
      amount: json['amount'].toString(),
      date: json['date'] ?? '',
    );
  }
}