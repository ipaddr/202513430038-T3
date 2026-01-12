import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../widgets/bottom_nav.dart'; // import widget bottom nav

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  final MapController _mapController = MapController();

  // Posisi awal (Jakarta)
  LatLng _currentPosition = const LatLng(-6.200000, 106.816666);

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  /// Fungsi untuk mendapatkan lokasi user (dengan izin)
  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Cek apakah GPS aktif
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      debugPrint('GPS tidak aktif.');
      return;
    }

    // Cek izin lokasi
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        debugPrint('Izin lokasi ditolak.');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      debugPrint('Izin lokasi ditolak permanen.');
      return;
    }

    // Jika izin OK → mulai stream posisi
    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // update setiap 10 meter
      ),
    ).listen((Position position) {
      final newPos = LatLng(position.latitude, position.longitude);
      setState(() {
        _currentPosition = newPos;
      });
    });
  }

  /// Gerakkan peta ke posisi pengguna
  void _moveToUser() {
    _mapController.move(_currentPosition, 15);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1565C0)),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListTile(leading: Icon(Icons.person), title: Text('Profil')),
            ListTile(leading: Icon(Icons.settings), title: Text('Pengaturan')),
          ],
        ),
      ),
      body: Stack(
        children: [
          // === PETA OPENSTREETMAP ===
          Positioned.fill(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _currentPosition,
                initialZoom: 13,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: const ['a', 'b', 'c'],
                  userAgentPackageName: 'com.example.ruteku',
                ),
                MarkerLayer(
                  markers: [
                    // Marker Bus
                    Marker(
                      point: const LatLng(-6.201, 106.818),
                      width: 60,
                      height: 60,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(
                            Icons.directions_bus,
                            color: Colors.red,
                            size: 32,
                          ),
                          Text("Bus A", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),

                    // Marker Halte
                    Marker(
                      point: const LatLng(-6.202, 106.817),
                      width: 60,
                      height: 60,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.location_on, color: Colors.blue, size: 32),
                          Text("Halte B", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),

                    // Marker Lokasi Pengguna
                    Marker(
                      point: _currentPosition,
                      width: 60,
                      height: 60,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(
                            Icons.person_pin_circle,
                            color: Colors.green,
                            size: 36,
                          ),
                          Text("Kamu", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // === Floating Search Bar ===
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Builder(
              builder: (innerContext) => Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.black54),
                      onPressed: () => Scaffold.of(innerContext).openDrawer(),
                    ),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Cari Rute, Halte, atau Alamat',
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.my_location,
                        color: Color(0xFF1565C0),
                      ),
                      onPressed: _moveToUser,
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // === BOTTOM NAVIGATION BAR ===
      bottomNavigationBar: const BottomNav(currentIndex: 0),
    );
  }
}
