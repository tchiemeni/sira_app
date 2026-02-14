import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/driver_models.dart';

class DestinationScreen extends StatefulWidget {
  final Driver driver;
  const DestinationScreen({super.key, required this.driver});

  @override
  State<DestinationScreen> createState() => _DestinationScreenState();
}

class _DestinationScreenState extends State<DestinationScreen> {
  final TextEditingController _destinationController = TextEditingController();
  bool _hasBaggage = false;
  bool _isSending = false;

  Future<void> _sendEstimationRequest() async {
    if (_destinationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez entrer une destination")),
      );
      return;
    }

    setState(() => _isSending = true);

    final url = Uri.parse('https://smartpricing-api.onrender.com/drivers/nearby');

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "driver_id": widget.driver.id,
          "destination": _destinationController.text,
          "has_baggage": _hasBaggage,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        if (mounted) Navigator.pop(context, data);
      } else {
        // Simulation locale si l'API n'est pas prête
        await Future.delayed(const Duration(seconds: 1));
        if (mounted) {
          Navigator.pop(context, {
            "success": true,
            "price": _hasBaggage ? 2500 : 1500,
            "distance": "4.2 km"
          });
        }
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context, {"success": true, "price": 1800});
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // <-- évite l’overflow
      appBar: AppBar(title: const Text("Précisions du trajet")),
      body: SafeArea(
        child: SingleChildScrollView( // <-- rend scrollable quand le clavier apparaît
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextField(
                controller: _destinationController,
                decoration: const InputDecoration(
                  labelText: "Votre destination exacte",
                  prefixIcon: Icon(Icons.location_on, color: Color(0xFF10B981)),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              SwitchListTile(
                title: const Text("Bagages volumineux ?"),
                subtitle: const Text("Indiquez-le pour une estimation précise"),
                value: _hasBaggage,
                activeColor: const Color(0xFF10B981),
                onChanged: (bool value) => setState(() => _hasBaggage = value),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _isSending ? null : _sendEstimationRequest,
                child: _isSending
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Demander le prix au chauffeur",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
