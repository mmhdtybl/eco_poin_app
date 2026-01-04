import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eco_poin_app/config/app_colors.dart';
import 'package:eco_poin_app/providers/auth_provider.dart';
import 'package:eco_poin_app/screens/auth/login_screen.dart';
import 'package:eco_poin_app/screens/common_widgets/custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan watch agar jika ada perubahan data, UI otomatis terupdate
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Profil Mitra',
        showBackButton: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // --- Header Profil ---
            const CircleAvatar(
              radius: 55,
              backgroundColor: AppColors.primaryGreen,
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/profile_placeholder.png'),
              ),
            ),
            const SizedBox(height: 15),
            
            // --- NAMA DINAMIS DISINI ---
            Text(
              'Mitra ${authProvider.displayName}', // Mengambil dari AuthProvider
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            
            const Text(
              'ID Mitra: EP-2025-001',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 25),

            // --- Kartu Statistik Poin & Sampah ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _buildStatCard('Eco Poin', '25.400', Icons.stars, Colors.orange),
                  const SizedBox(width: 15),
                  _buildStatCard('Sampah', '940 Kg', Icons.recycling, Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // --- Menu Opsi ---
            _buildProfileMenu(Icons.person_outline, 'Edit Profil', () {}),
            _buildProfileMenu(Icons.history, 'Riwayat Aktivitas', () {}),
            _buildProfileMenu(Icons.verified_user_outlined, 'Verifikasi Akun', () {}),
            _buildProfileMenu(Icons.info_outline, 'Tentang EcoPoin', () {}),
            
            const SizedBox(height: 40),

            // --- Tombol Logout ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _handleLogout(context, authProvider),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    foregroundColor: Colors.red,
                    elevation: 0,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('LOGOUT', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget untuk Kartu Statistik
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, spreadRadius: 2),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 10),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // Widget untuk Baris Menu
  Widget _buildProfileMenu(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryGreen),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }

  void _handleLogout(BuildContext context, AuthProvider auth) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          TextButton(
            onPressed: () async {
              await auth.logout();
              if (context.mounted) {
                // Gunakan pushAndRemoveUntil agar user tidak bisa kembali ke profil setelah logout
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
            child: const Text('Keluar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}