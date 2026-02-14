import 'package:google_maps_flutter/google_maps_flutter.dart';

class Driver {
  final String id;
  final String name;
  final String phone;
  final String type; // vehicle_type
  final String plate; // vehicle_plate
  final String? color; // vehicle_color peut être null
  final double rating;
  final int totalRides;
  final LatLng position;
  final bool isAvailable;
  final double distance;
  final int estimatedArrival;

  Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.type,
    required this.plate,
    this.color,
    required this.rating,
    required this.totalRides,
    required this.position,
    required this.isAvailable,
    required this.distance,
    required this.estimatedArrival,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    final location = json['location'] ?? {};
    return Driver(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      type: json['vehicle_type'],
      plate: json['vehicle_plate'],
      color: json['vehicle_color'],
      rating: (json['rating'] as num).toDouble(),
      totalRides: json['total_rides'] ?? 0,
      position: LatLng(
        (location['lat'] as num).toDouble(),
        (location['lng'] as num).toDouble(),
      ),
      isAvailable: json['is_available'] ?? false,
      distance: (json['distance'] as num).toDouble(),
      estimatedArrival: json['estimated_arrival'] ?? 0,
    );
  }
}
