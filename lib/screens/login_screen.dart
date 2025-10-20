import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk mengambil teks dari form
  final _nameController = TextEditingController();
  // Kunci untuk validasi form
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _navigateToHome() {
    // Validasi form terlebih dahulu
    if (_formKey.currentState!.validate()) {
      // Jika valid, pindah ke HomeScreen dan kirimkan nama
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(name: _nameController.text),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Ini akan menghilangkan fokus dari TextFormField saat area lain diketuk
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.softLavender,
        body: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ikon Aplikasi
                Image.asset('assets/icons/icon.png', width: 120),
                const SizedBox(height: 20),
                const Text(
                  'My Dopamine❤',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    color: AppColors.deepPurpleText,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const SizedBox(height: 30),

                // Form Input Nama
                Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: _nameController,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Ketik nama kamu disini ya...',
                      labelStyle: TextStyle(
                          color: AppColors.deepPurpleText.withOpacity(0.7)),
                      floatingLabelAlignment: FloatingLabelAlignment.start,
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      errorStyle: const TextStyle(
                        color: AppColors.loveRed,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Validasi: tidak boleh kosong
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama tidak boleh kosong ya!';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 24),

                // Tombol Masuk
                ElevatedButton(
                  onPressed: _navigateToHome,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.loveRed,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Masuk',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.pureWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
