import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/trip_model.dart';

class TripHistoryScreen extends StatefulWidget {
  const TripHistoryScreen({super.key});

  @override
  State<TripHistoryScreen> createState() => _TripHistoryScreenState();
}

class _TripHistoryScreenState extends State<TripHistoryScreen> {
  
  Future<List<Trip>> _fetchTrips() async {
    final url = Uri.parse('https://smartpricing-api.onrender.com/trips/history');

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List tripsJson = data['trips'] ?? [];
        return tripsJson.map((json) => Trip.fromJson(json)).toList();
      } else {
        // Si l'API n'est pas prête (404), on renvoie des données de simulation
        return _getMockTrips();
      }
    } catch (e) {
      print("Erreur API Trajets: $e");
      return _getMockTrips(); // Retour aux données de test en cas d'erreur réseau
    }
  }

  List<Trip> _getMockTrips() {
    return [
      Trip(id: "1", pickup: "Super U, Bali", destination: "Akwa", date: "14/02/2026", price: "1500 FCFA", driverName: "Marie Ndi", vehicleType: "moto"),
      Trip(id: "2", pickup: "Bonapriso", destination: "Aéroport", date: "13/02/2026", price: "3000 FCFA", driverName: "Paul Tamo", vehicleType: "taxi"),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Trajets", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: FutureBuilder<List<Trip>>(
        future: _fetchTrips(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF10B981)));
          }

          final trips = snapshot.data ?? [];

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: trips.length,
            itemBuilder: (context, index) {
              final trip = trips[index];
              return _buildTripCard(trip);
            },
          );
        },
      ),
    );
  }

  Widget _buildTripCard(Trip trip) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(trip.date, style: const TextStyle(color: Colors.grey)),
                Text(trip.price, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
              ],
            ),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(trip.vehicleType == 'taxi' ? Icons.local_taxi : Icons.motorcycle, color: Colors.blue),
              title: Text("${trip.pickup} → ${trip.destination}"),
              subtitle: Text("Chauffeur : ${trip.driverName}"),
            ),
          ],
        ),
      ),
    );
  }
}