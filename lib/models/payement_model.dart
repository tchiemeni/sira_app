// class Payment {
//   final String id;
//   final String date;
//   final double amount;
//   final String driverName;
//   final String destination;
//   final String status; // 'success', 'pending', etc.

//   Payment({
//     required this.id,
//     required this.date,
//     required this.amount,
//     required this.driverName,
//     required this.destination,
//     required this.status,
//   });

//   factory Payment.fromJson(Map<String, dynamic> json) {
//     return Payment(
//       id: json['id'].toString(),
//       date: json['date'] ?? '',
//       amount: (json['amount'] as num).toDouble(),
//       driverName: json['driver_name'] ?? 'Chauffeur inconnu',
//       destination: json['destination'] ?? 'Non spécifiée',
//       status: json['status'] ?? 'completed',
//     );
//   }
// }

class Payment {
  final String id;
  final String driverName;
  final String vehicleType;
  final String vehiclePlate;
  final String vehicleColor;
  final double rating;
  final double distance;
  final String status; 

  Payment({
    required this.id,
    required this.driverName,
    required this.vehicleType,
    required this.vehiclePlate,
    required this.vehicleColor,
    required this.rating,
    required this.distance,
    required this.status,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      driverName: json['name'],
      vehicleType: json['vehicle_type'],
      vehiclePlate: json['vehicle_plate'],
      vehicleColor: json['vehicle_color'],
      rating: (json['rating'] as num).toDouble(),
      distance: (json['distance'] as num).toDouble(),
      status: json['status'] ?? 'completed',
    );
  }
}
