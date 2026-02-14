import 'package:flutter/material.dart';
import 'package:sira_app/screens/login_sreen.dart';
//import 'package:google_fonts/google_fonts.dart'; // N'oubliez pas l'import
import 'theme/app_theme.dart';      // Importez votre thème

void main() {
  runApp(const SiraApp());
}

class SiraApp extends StatelessWidget {
  const SiraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIRA - Transport de Confiance',
      debugShowCheckedModeBanner: false, // Enlève la bannière "Debug" pour le jury
      
      // On applique ici le thème qu'on a créé ensemble
      theme: SiraTheme.lightTheme, 
      
      // La page de démarrage (Home) sera notre écran de tarification
      home: LoginScreen(), // Remplacez par PricingScreen() si vous voulez démarrer directement sur la tarification
    );
  }
}