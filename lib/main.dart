import 'package:flutter/material.dart';
import 'package:ruteku/screens/beranda_screen.dart';
import 'package:ruteku/screens/halte_screen.dart';
import 'package:ruteku/screens/informasi_screen.dart';
import 'package:ruteku/screens/rute_screen.dart';
import 'package:ruteku/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ruteku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),

      // Halaman awal → SplashScreen
      initialRoute: '/',

      // Daftar route navigasi
      routes: {
        '/': (context) => const SplashScreen(),
        '/beranda': (context) => const BerandaScreen(),
        '/rute': (context) => const RuteScreen(),
        '/halte': (context) => const HalteScreen(),
        '/informasi': (context) => const InformasiScreen(),
      },
    );
  }
}
