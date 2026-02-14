import 'package:flutter/material.dart';
import 'package:sira_app/models/payement_model.dart';

class PaymentHistoryScreen extends StatefulWidget {
  const PaymentHistoryScreen({super.key});

  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen> {
  late Future<List<Payment>> _paymentsFuture;

  @override
  void initState() {
    super.initState();
    // Ici on utilise des données en dur pour tester
    _paymentsFuture = _fetchPaymentHistory();
  }

  Future<List<Payment>> _fetchPaymentHistory() async {
    // Données fictives en dur
    await Future.delayed(const Duration(seconds: 1)); // Simule un délai réseau
    return [
      Payment(
        id: "1",
        driverName: "Jean",
        vehicleType: "Taxi",
        vehiclePlate: "LT-000-AA",
        vehicleColor: "Bleu",
        rating: 4.5,
        distance: 2.3,
        status: "Payé",
      ),
      Payment(
        id: "2",
        driverName: "Marie",
        vehicleType: "Moto",
        vehiclePlate: "MT-123-CD",
        vehicleColor: "Rouge",
        rating: 4.2,
        distance: 1.1,
        status: "Payé",
      ),
      Payment(
        id: "3",
        driverName: "Paul",
        vehicleType: "Taxi",
        vehiclePlate: "LT-789-EF",
        vehicleColor: "Vert",
        rating: 3.9,
        distance: 3.5,
        status: "Payé",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Paiements", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: FutureBuilder<List<Payment>>(
        future: _paymentsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF10B981)));
          } else if (snapshot.hasError) {
            return Center(child: Text("Erreur: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Aucun historique de paiement disponible."));
          }

          final payments = snapshot.data!;

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: payments.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              final payment = payments[index];
              return ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE1F5FE),
                  child: Icon(Icons.receipt_long, color: Colors.blue),
                ),
                title: Text(payment.vehicleType, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("${payment.vehiclePlate} • ${payment.driverName}"),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("${payment.distance.toInt()} km", 
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 16)),
                    Text(payment.status, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
