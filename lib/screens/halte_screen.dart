import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../widgets/bottom_nav.dart';

class HalteScreen extends StatefulWidget {
  const HalteScreen({super.key});

  @override
  State<HalteScreen> createState() => _HalteScreenState();
}

class _HalteScreenState extends State<HalteScreen> {
  LatLng? _currentPosition;
  final MapController _mapController = MapController();
  final Distance _distance = const Distance();

  // Contoh data halte (nanti bisa diganti dengan data dari database atau API)
  final List<Map<String, dynamic>> halteList = [
    {'nama': 'Halte Kampus A', 'lat': -6.2001, 'lng': 106.8167},
    {'nama': 'Halte Terminal Utama', 'lat': -6.2015, 'lng': 106.8200},
    {'nama': 'Halte Mall Kota', 'lat': -6.1970, 'lng': 106.8220},
    {'nama': 'Halte Pasar Lama', 'lat': -6.2032, 'lng': 106.8231},
  ];

  List<Map<String, dynamic>> halteTerdekat = [];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Layanan lokasi tidak aktif')),
      );
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Izin lokasi ditolak')));
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Izin lokasi ditolak permanen')),
      );
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = LatLng(position.latitude, position.longitude);
    });

    _hitungJarakHalte();
    _mapController.move(_currentPosition!, 15.0);
  }

  void _hitungJarakHalte() {
    if (_currentPosition == null) return;

    List<Map<String, dynamic>> hasil = halteList.map((halte) {
      final jarak = _distance.as(
        LengthUnit.Meter,
        _currentPosition!,
        LatLng(halte['lat'], halte['lng']),
      );

      return {
        'nama': halte['nama'],
        'lat': halte['lat'],
        'lng': halte['lng'],
        'jarak': jarak,
      };
    }).toList();

    hasil.sort((a, b) => a['jarak'].compareTo(b['jarak']));

    setState(() {
      halteTerdekat = hasil;
    });
  }

  String _formatJarak(double jarak) {
    if (jarak >= 1000) {
      return "${(jarak / 1000).toStringAsFixed(2)} km";
    } else {
      return "${jarak.toStringAsFixed(0)} m";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halte Terdekat'),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: _currentPosition == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: _currentPosition!,
                    initialZoom: 15.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.app',
                    ),
                    MarkerLayer(
                      markers: [
                        // Marker posisi pengguna
                        Marker(
                          point: _currentPosition!,
                          width: 40,
                          height: 40,
                          child: const Icon(
                            Icons.my_location,
                            color: Colors.blue,
                            size: 32,
                          ),
                        ),
                        // Marker halte
                        ...halteTerdekat.map(
                          (halte) => Marker(
                            point: LatLng(halte['lat'], halte['lng']),
                            width: 60,
                            height: 60,
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.directions_bus,
                                  color: Colors.red,
                                  size: 28,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    halte['nama'],
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Daftar halte terdekat di bawah
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 200,
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: halteTerdekat.isEmpty
                        ? const Center(child: Text('Tidak ada halte ditemukan'))
                        : ListView.builder(
                            itemCount: halteTerdekat.length,
                            itemBuilder: (context, index) {
                              final halte = halteTerdekat[index];
                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.directions_bus,
                                    color: Colors.red,
                                  ),
                                  title: Text(halte['nama']),
                                  subtitle: Text(
                                    'Jarak: ${_formatJarak(halte['jarak'])}',
                                    style: const TextStyle(
                                      color: Colors.black54,
                                    ),
                                  ),
                                  onTap: () {
                                    _mapController.move(
                                      LatLng(halte['lat'], halte['lng']),
                                      17.0,
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: const BottomNav(currentIndex: 2),
    );
  }
}
