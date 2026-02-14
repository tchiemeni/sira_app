// Dans pricing_screen.dart
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// ... autres imports

class PricingScreen extends StatelessWidget {
  final Set<Marker> markers;
  final String? mapStyle;
  final Function(GoogleMapController) onMapCreated;
  final Function(LatLng) onTap;

  const PricingScreen({
    super.key, 
    required this.markers, 
    this.mapStyle, 
    required this.onMapCreated,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // On ne met PAS de Scaffold ici, juste la carte
    return GoogleMap(
      initialCameraPosition: const CameraPosition(target: LatLng(4.0350, 9.6941), zoom: 15.0),
      markers: markers,
      style: mapStyle,
      myLocationEnabled: true,
      onMapCreated: onMapCreated,
      onTap: onTap,
    );
  }
}