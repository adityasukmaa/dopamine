import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  // Variabel untuk menampung nama
  final String name;

  // Constructor untuk menerima nama
  const HomeScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dopamine❤'),
        backgroundColor: AppColors.warmPink,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Selamat Ulang Tahun,',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w300,
                  color: AppColors.deepPurpleText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                // Tampilkan nama yang sudah diinputkan
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurpleText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
