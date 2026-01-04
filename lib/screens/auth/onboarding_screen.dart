import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';
import 'login_screen.dart';
import 'package:eco_poin_app/screens/auth/register_screen.dart'; // Sesuaikan path register Anda

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- Bagian Logo Utama ---
                Image.asset(
                  'assets/images/4.png', // Menggunakan asset logo Anda
                  height: 280, // Ukuran disesuaikan agar dominan di tengah
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 60),

                // --- Tombol Login ---
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32), // Hijau sesuai desain
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // --- Tombol Register ---
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF2E7D32), width: 1.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      "Register",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // --- Divider "Or Login with" ---
                Row(
                  children: const [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "Or Login with",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),
                const SizedBox(height: 30),

                // --- Tombol Sosial Media ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildSocialItem('assets/images/ic_facebook.png'), // Pastikan file ada
                    _buildSocialItem('assets/images/ic_google.png'),
                    _buildSocialItem('assets/images/ic_apple.png'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget pembantu untuk kotak ikon sosial media
  Widget _buildSocialItem(String assetPath) {
    return Container(
      height: 60,
      width: 85,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Image.asset(
          assetPath,
          height: 30, // Ukuran ikon di dalam kotak
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Placeholder jika gambar asset belum ditambahkan
            return const Icon(Icons.account_circle, color: Colors.grey);
          },
        ),
      ),
    );
  }
}