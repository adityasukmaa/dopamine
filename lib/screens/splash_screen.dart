// lib/presentation/splash_screen.dart

import 'dart:async';
import 'package:dopamine/screens/login_screen.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Setup controller animasi
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Setup animasi (fade in & scale)
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    // Mulai animasi
    _controller.forward();

    // Timer untuk pindah ke halaman utama
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // Jangan lupa dispose controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.softLavender,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ikon aplikasi dengan animasi
            ScaleTransition(
              scale: _animation,
              child: FadeTransition(
                opacity: _animation,
                child: Image.asset(
                  'assets/icons/icon.png', // Pastikan ikon ada di folder assets
                  width: 150,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Pesan sambutan
            const Text(
              'For My Dopamine❤',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w300,
                color: AppColors.deepPurpleText,
              ),
            ),
            const SizedBox(height: 20),

            // Loading indicator yang menarik
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.loveRed),
            ),
          ],
        ),
      ),
    );
  }
}
