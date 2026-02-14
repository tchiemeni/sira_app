import 'package:flutter/material.dart';
import 'package:sira_app/models/driver_models.dart';


class PricingCard extends StatelessWidget {
  final Driver driver;
  final VoidCallback onConfirm;

  PricingCard({required this.driver, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    // Logique : La moto est moins chère que le taxi
    int basePrice = (driver.type == 'Taxi') ? 500 : 250;
    
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Détail du trajet (${driver.type})", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          SizedBox(height: 15),
          _priceRow("Prix de base", "$basePrice FCFA"),
          _priceRow("Distance (Calculée)", "+ 350 FCFA"),
          _priceRow("Heure de pointe", "+ 150 FCFA", isAccent: true),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total estimé", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text("${basePrice + 500} FCFA", style: TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 15),
          ElevatedButton(
            onPressed: onConfirm,
            child: Text("Confirmer avec Mobile Money"),
            style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50), backgroundColor: Colors.green),
          )
        ],
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool isAccent = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: TextStyle(color: isAccent ? Colors.orange : Colors.black)),
        ],
      ),
    );
  }
}