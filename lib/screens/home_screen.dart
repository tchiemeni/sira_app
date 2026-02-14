import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';

// Tes Imports
import 'package:sira_app/models/driver_models.dart';
import 'package:sira_app/screens/payement_history_screen.dart';
import 'package:sira_app/screens/trip_history_screen.dart';
import '../widgets/pricing_card.dart';
import '../widgets/driver_info_card.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic> userData;

  const HomeScreen({super.key, required this.userData});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Variables Google Maps
  GoogleMapController? mapController;
  Set<Marker> _markers = {};
  String? _mapStyle;
  
  // Variables d'état
  Driver? selectedDriver;
  String currentStep = 'none'; // 'none', 'exploration', 'waiting', 'negotiation'
  List<Driver> _apiDrivers = [];
  bool _isLoading = true;
  bool _canShowLocation = false;

  @override
  void initState() {
    super.initState();
    _loadMapStyle();
    _checkLocationPermission();
    _fetchNearbyDrivers();
  }

  // --- LOGIQUE INITIALISATION ---

  void _loadMapStyle() {
    rootBundle.loadString('assets/map_style.txt').then((string) {
      setState(() => _mapStyle = string);
    });
  }

  Future<void> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
      setState(() => _canShowLocation = true);
    }
  }

  // --- LOGIQUE API ---

  Future<void> _fetchNearbyDrivers() async {
  final url = Uri.parse('https://smartpricing-api.onrender.com/drivers/nearby');
  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List driversJson = data['drivers'];

      setState(() {
        _apiDrivers = driversJson.map((json) => Driver.fromJson(json)).toList();
        _isLoading = false;
        _updateMarkers();
      });
    } else {
      throw Exception("Erreur serveur: ${response.statusCode}");
    }
  } catch (e) {
    print("Erreur API : $e");
    setState(() => _isLoading = false);
  }
}


  void _updateMarkers() {
    setState(() {
      _markers = _apiDrivers.map((d) {
        return Marker(
          markerId: MarkerId(d.id),
          position: d.position,
          icon: BitmapDescriptor.defaultMarkerWithHue(
            d.type.toLowerCase() == 'taxi' ? BitmapDescriptor.hueYellow : BitmapDescriptor.hueOrange
          ),
          onTap: () => setState(() {
            selectedDriver = d;
            currentStep = 'exploration';
          }),
        );
      }).toSet();
    });
  }

  // --- UI COMPONENTS ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildSideMenu(),
      // AppBar transparente pour voir la carte dessous mais avoir le bouton menu
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black, size: 30),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          _buildGoogleMap(),

          if (_isLoading)
            const Center(child: CircularProgressIndicator(color: Color(0xFF10B981))),

          // Panneau de contrôle en bas
          if (selectedDriver != null)
            Align(
              alignment: Alignment.bottomCenter,
              child: _buildDynamicPanel(),
            ),
        ],
      ),
    );
  }

  Widget _buildGoogleMap() {
    return GoogleMap(
      initialCameraPosition: const CameraPosition(target: LatLng(4.0350, 9.6941), zoom: 15.0),
      myLocationEnabled: _canShowLocation,
      myLocationButtonEnabled: false, // On peut créer notre propre bouton plus tard
      markers: _markers,
      style: _mapStyle,
      onMapCreated: (controller) => mapController = controller,
      onTap: (_) => setState(() {
        selectedDriver = null;
        currentStep = 'none';
      }),
    );
  }

  Widget _buildDynamicPanel() {
    if (currentStep == 'exploration') {
      return DriverInfoCard(
        driver: selectedDriver!,
        onSendNotification: () {
          setState(() => currentStep = 'waiting');
          // Simulation négociation
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) setState(() => currentStep = 'negotiation');
          });
        },
      );
    } else if (currentStep == 'waiting') {
      return _buildWaitingCard();
    } else if (currentStep == 'negotiation') {
      return PricingCard(
        driver: selectedDriver!,
        onConfirm: () => _startTransaction(),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildWaitingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: Color(0xFF10B981)),
          const SizedBox(height: 20),
          Text("Demande envoyée à ${selectedDriver?.name}...", 
               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const Text("En attente du prix proposé par le chauffeur..."),
          TextButton(
            onPressed: () => setState(() => selectedDriver = null),
            child: const Text("Annuler", style: TextStyle(color: Colors.red)),
          )
        ],
      ),
    );
  }

  Widget _buildSideMenu() {
    final String name = widget.userData['name'] ?? "Utilisateur";
    final String phone = widget.userData['phone'] ?? "Sans numéro";
    final String role = widget.userData['role'] ?? "client";

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF10B981)),
            accountName: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            accountEmail: Text(role == 'driver' ? "Chauffeur SIRA ($phone)" : "Passager SIRA ($phone)"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                role == 'driver' ? Icons.drive_eta : Icons.person,
                size: 40,
                color: const Color(0xFF10B981),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.payment), 
            title: const Text("Historique de paiement"),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentHistoryScreen())),
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text("Mes trajets"),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TripHistoryScreen())),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Déconnexion", style: TextStyle(color: Colors.red)),
            onTap: () => Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false),
          ),
        ],
      ),
    );
  }

  void _startTransaction() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Course confirmée avec ${selectedDriver?.name} !"),
        backgroundColor: Colors.green,
      ),
    );
  }
}