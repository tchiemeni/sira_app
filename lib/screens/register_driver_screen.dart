import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sira_app/screens/home_screen.dart';

class RegisterDriverScreen extends StatefulWidget {
  const RegisterDriverScreen({super.key});

  @override
  State<RegisterDriverScreen> createState() => _RegisterDriverScreenState();
}

class _RegisterDriverScreenState extends State<RegisterDriverScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _plateController = TextEditingController();
  String _vehicleType = 'taxi'; 
  bool _isLoading = false;

  Future<void> _register() async {
    setState(() => _isLoading = true);
    // URL vers ton API Render
    final url = Uri.parse('https://smartpricing-api.onrender.com/auth/register');
    
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "name": _nameController.text,
          "phone": _phoneController.text.trim(),
          "password": _passwordController.text,
          "role": "driver",
          "vehicle_type": _vehicleType,
          "vehicle_plate": _plateController.text.toUpperCase(),
        }),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
       if (mounted) {
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(
          // 2. On passe les données au HomeScreen
          builder: (context) => HomeScreen(userData: data['user'] ?? data),
        ),
      );
    }
      }
    } catch (e) {
      print("Erreur: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Compte Chauffeur")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Nom Complet", prefixIcon: Icon(Icons.person))),
            const SizedBox(height: 15),
            TextField(controller: _phoneController, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: "Numéro de téléphone", prefixIcon: Icon(Icons.phone))),
            const SizedBox(height: 15),
            TextField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: "Mot de passe", prefixIcon: Icon(Icons.lock))),
            const SizedBox(height: 15),
            const Text("Votre véhicule :"),
            Row(
              children: [
                Radio(value: 'taxi', groupValue: _vehicleType, onChanged: (val) => setState(() => _vehicleType = val.toString())),
                const Text("Taxi"),
                Radio(value: 'moto', groupValue: _vehicleType, onChanged: (val) => setState(() => _vehicleType = val.toString())),
                const Text("Moto"),
              ],
            ),
            TextField(controller: _plateController, decoration: const InputDecoration(labelText: "Immatriculation (ex: LT001AB)", prefixIcon: Icon(Icons.vignette))),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981), minimumSize: const Size(double.infinity, 55)),
              onPressed: _isLoading ? null : _register,
              child: _isLoading ? const CircularProgressIndicator() : const Text("S'inscrire", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}