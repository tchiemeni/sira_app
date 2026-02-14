import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sira_app/screens/home_screen.dart';
import 'dart:convert';
import 'package:sira_app/screens/user_type_selection_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // --- CONTROLLERS ---
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  // --- LOGIQUE DE CONNEXION ---
  Future<void> _login() async {
    // Validation basique
    if (_phoneController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
      return;
    }

    setState(() => _isLoading = true);

    final url = Uri.parse('https://smartpricing-api.onrender.com/auth/login');
    
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "phone": _phoneController.text.trim(), // On envoie le téléphone au lieu de l'email
          "password": _passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        String role = data['user']['role']; // 'client' ou 'driver'

        if (mounted) {
          if (role == 'client') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen(userData: data['user'])),
            );
          } else {
            // Dashboard Chauffeur (à venir)
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Bienvenue Chauffeur !")),
            );
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Téléphone ou mot de passe incorrect")),
        );
      }
    } catch (e) {
      print("Erreur Login: $e");
      // MOCK pour le Hackathon en cas de panne serveur
      //_simulateLogin();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  

  // --- INTERFACE ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const SizedBox(height: 50),
              // Logo
              const Icon(Icons.location_on, size: 80, color: Color(0xFF10B981)),
              const Text(
                "SIRA",
                style: TextStyle(
                  fontSize: 32, 
                  fontWeight: FontWeight.bold, 
                  color: Color(0xFF10B981),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              const Text("Votre trajet au juste prix", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 50),
              
              // Champ Téléphone
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Numéro de téléphone",
                  hintText: "6xxxxxxxx",
                  prefixIcon: const Icon(Icons.phone_android),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
              
              // Champ Mot de passe
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Mot de passe",
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 35),
              
              // Bouton Connexion
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                  ),
                  onPressed: _isLoading ? null : _login,
                  child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Se connecter", 
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Lien Inscription
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => const UserTypeSelectionScreen())
                  );
                },
                child: const Text(
                  "Pas encore de compte ? Inscrivez-vous",
                  style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.w600),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}