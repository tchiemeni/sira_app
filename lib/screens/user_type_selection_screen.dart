import 'package:flutter/material.dart';
import 'package:sira_app/screens/register_client_screen.dart';
import 'package:sira_app/screens/register_driver_screen.dart';

class UserTypeSelectionScreen extends StatelessWidget {
  const UserTypeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea( // évite que ça déborde sous la barre de statut
        child: SingleChildScrollView( // rend la page scrollable si besoin
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.location_on, size: 80, color: Color(0xFF10B981)),
              const SizedBox(height: 20),
              const Text(
                "Bienvenue sur SIRA",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Choisissez votre profil pour continuer",
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // BOUTON CLIENT
              _buildSelectionCard(
                context,
                title: "Je suis un Client",
                subtitle: "Je souhaite commander une course",
                icon: Icons.person,
                color: Colors.blue,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterClientScreen()),
                ),
              ),

              const SizedBox(height: 20),

              // BOUTON CHAUFFEUR
              _buildSelectionCard(
                context,
                title: "Je suis un Chauffeur",
                subtitle: "Je souhaite transporter des passagers",
                icon: Icons.directions_car,
                color: const Color(0xFF10B981),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterDriverScreen()),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity, // occupe toute la largeur disponible
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: color.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 20),
            Expanded( // évite que le texte déborde
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.grey)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
