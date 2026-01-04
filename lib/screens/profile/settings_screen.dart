import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eco_poin_app/config/app_colors.dart';
import 'package:eco_poin_app/providers/auth_provider.dart';
import 'package:eco_poin_app/screens/auth/login_screen.dart';
import 'package:eco_poin_app/screens/common_widgets/custom_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil data dari AuthProvider untuk fungsi logout
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      // Menggunakan Custom AppBar yang sudah kita buat
      appBar: const CustomAppBar(
        title: 'Pengaturan Profil',
        showBackButton: false, // Karena ini adalah tab utama
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            
            // --- Bagian Informasi Profil ---
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color.fromARGB(255, 81, 174, 88),
             child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/profile_placeholder.png'), // Foto dummy
              ),
            ),
            const SizedBox(height: 12),
             Text(
              'Mitra ${authProvider.displayName}', // Mengambil dari AuthProvider
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            
            const Text(
              'mitra_jaya@ecopoin.com',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 30),

            // --- Daftar Menu Pengaturan ---
            _buildMenuTile(
              icon: Icons.sell_outlined,
              title: 'Pengaturan Harga Sampah',
              subtitle: 'Update harga beli sampah hari ini',
              onTap: () {
                // Navigasi ke PriceSettingScreen jika sudah dibuat
              },
            ),
            _buildMenuTile(
              icon: Icons.notifications_none,
              title: 'Notifikasi',
              subtitle: 'Atur suara dan peringatan',
              onTap: () {},
            ),
            _buildMenuTile(
              icon: Icons.security,
              title: 'Keamanan Akun',
              subtitle: 'Ubah password dan privasi',
              onTap: () {},
            ),
            _buildMenuTile(
              icon: Icons.help_outline,
              title: 'Pusat Bantuan',
              subtitle: 'Panduan penggunaan aplikasi',
              onTap: () {},
            ),

            const SizedBox(height: 40),

            // --- Tombol Keluar (Logout) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _confirmLogout(context, authProvider),
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text(
                    'KELUAR DARI APLIKASI',
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('EcoPoin v1.0.0', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // Widget pendukung untuk baris menu
  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.backgroundGreen,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primaryGreen),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }

  // Dialog Konfirmasi sebelum logout
  void _confirmLogout(BuildContext context, AuthProvider auth) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('BATAL', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              auth.logout();
              // Kembali ke layar login dan bersihkan semua navigasi sebelumnya
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('YA, KELUAR', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}