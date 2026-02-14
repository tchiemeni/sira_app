class Trip {
  final String id;
  final String pickup;
  final String destination;
  final String date;
  final String price;
  final String driverName;
  final String vehicleType;

  Trip({
    required this.id,
    required this.pickup,
    required this.destination,
    required this.date,
    required this.price,
    required this.driverName,
    required this.vehicleType,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'].toString(),
      pickup: json['pickup_location'] ?? 'Position actuelle',
      destination: json['destination_location'] ?? 'Destination',
      date: json['created_at'] ?? '',
      price: "${json['final_price']} FCFA",
      driverName: json['driver_name'] ?? 'Chauffeur',
      vehicleType: json['vehicle_type'] ?? 'taxi',
    );
  }
}