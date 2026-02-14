import 'package:flutter/material.dart';
import 'package:sira_app/models/driver_models.dart';
import 'package:sira_app/screens/destination_screen.dart';

class DriverInfoCard extends StatelessWidget {
  final Driver driver;
  final VoidCallback onSendNotification; // Cette fonction sera liée à la navigation

  const DriverInfoCard({
    super.key, 
    required this.driver, 
    required this.onSendNotification
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.grey[100],
              child: Icon(
                driver.type == 'taxi' ? Icons.local_taxi : Icons.motorcycle,
                color: const Color(0xFF10B981),
              ),
            ),
            title: Text(driver.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${driver.color} • ${driver.plate} • ${driver.rating} ⭐"),
            trailing: Text("${driver.distance} km", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 50, // Un peu plus grand pour le confort
            child: ElevatedButton(
              onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DestinationScreen(driver: driver),
                    ),
                  ).then((result) {
                    // Tu peux récupérer le prix estimé renvoyé par DestinationScreen
                    if (result != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Prix estimé : ${result['price']} FCFA"),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  });
                },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                "Envoyer une demande", 
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
              ),
            ),
          ),
        ],
      ),
    );
  }
}