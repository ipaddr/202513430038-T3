import 'dart:async';

import 'package:flutter/material.dart';

import 'login_screen.dart'; // arahkan ke halaman berikut setelah splash

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Simulasi loading 3 detik sebelum masuk ke home
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Gambar ikon bus
            Image.asset(
              'assets/bus_icon.png', // pastikan sesuai nama file kamu
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 24),

            // Judul Aplikasi
            const Text(
              'RuteKu',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D47A1), // biru tua elegan
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 8),

            // Deskripsi
            const Text(
              'Temukan Rute dan Busmu dengan Mudah',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
