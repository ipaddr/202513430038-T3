import 'package:flutter/material.dart';

/// Widget Bottom Navigation Bar global
/// - Dapat dipanggil dari setiap screen.
/// - Navigasi antar halaman menggunakan named routes.
class BottomNav extends StatelessWidget {
  final int currentIndex;

  const BottomNav({super.key, required this.currentIndex});

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex)
      return; // kalau tab yang sama, tidak pindah halaman

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/beranda');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/rute');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/halte');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/informasi');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => _onItemTapped(context, index),
      selectedItemColor: const Color(0xFF1565C0),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Beranda'),
        BottomNavigationBarItem(icon: Icon(Icons.alt_route), label: 'Rute'),
        BottomNavigationBarItem(
          icon: Icon(Icons.directions_bus),
          label: 'Halte',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Informasi'),
      ],
    );
  }
}
