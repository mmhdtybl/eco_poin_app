import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Wajib ada untuk menarik data provider
import 'package:eco_poin_app/config/app_colors.dart';
import 'package:eco_poin_app/providers/auth_provider.dart';
import 'package:eco_poin_app/screens/common_widgets/bottom_navigation_bar.dart';
import 'package:eco_poin_app/screens/mitra/transaction_screen.dart'; 
import 'package:eco_poin_app/screens/mitra/financial_screen.dart'; 
import 'package:eco_poin_app/screens/profile/settings_screen.dart'; 
import 'package:eco_poin_app/screens/mitra/scan_barcode_screen.dart';
import 'package:eco_poin_app/screens/profile/profile_screen.dart';

// --- WRAPPER UTAMA ---
class MitraDashboardWrapper extends StatefulWidget {
  const MitraDashboardWrapper({super.key});

  @override
  State<MitraDashboardWrapper> createState() => _MitraDashboardWrapperState();
}

class _MitraDashboardWrapperState extends State<MitraDashboardWrapper> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _widgetOptions = <Widget>[
      MitraHomeScreen(
        onProfileClick: () => _onItemTapped(5),
        onNavClick: (index) => _onItemTapped(index),
      ),
      const TransactionScreen(),
      const ScanBarcodeScreen(),
      const FinancialScreen(),
      const SettingsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex > 4 ? 4 : _selectedIndex,
        onTabTapped: _onItemTapped,
      ),
    );
  }
}

// --- KOMPONEN HOME SCREEN ---
class MitraHomeScreen extends StatelessWidget {
  final VoidCallback onProfileClick;
  final Function(int) onNavClick;

  const MitraHomeScreen({
    super.key, 
    required this.onProfileClick,
    required this.onNavClick,
  });

  @override
  Widget build(BuildContext context) {
    // PERBAIKAN: Ambil data authProvider di sini
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 40),
              // --- Bagian Header ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Welcome', style: TextStyle(color: AppColors.grey)),
                      Text(
                        // Sekarang variabel authProvider sudah dikenali
                        'Mitra ${authProvider.displayName}', 
                        style: const TextStyle(
                          fontSize: 22, 
                          fontWeight: FontWeight.bold, 
                          color: AppColors.primaryGreen
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: onProfileClick,
                    child: const CircleAvatar(
                      radius: 25,
                      backgroundColor: Color.fromARGB(255, 69, 120, 73),
                      backgroundImage: AssetImage('assets/images/profile_placeholder.png'), 
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildSummaryCard(),
              const SizedBox(height: 20),
              const Text('Nasabah Terakhir', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _buildRecentCustomers(),
              const SizedBox(height: 20),
              const Text('Transaksi Terakhir', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _buildRecentTransactions(),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET HELPERS ---

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Total Pemasukan', style: TextStyle(color: AppColors.white, fontSize: 16)),
          const Text(
            'Rp12.075.000,00', 
            style: TextStyle(color: AppColors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Sampah Terkumpul:', style: TextStyle(color: AppColors.lightGreen, fontSize: 14)),
              const Text(
                '940 Kg',
                style: TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Divider(color: AppColors.lightGreen, height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildQuickActionButton(Icons.compare_arrows, 'Transaksi', () => onNavClick(1)),
              _buildQuickActionButton(Icons.account_balance_wallet, 'Keuangan', () => onNavClick(3)),
              _buildQuickActionButton(Icons.settings, 'Pengaturan', () => onNavClick(4)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.lightGreen,
            child: Icon(icon, color: AppColors.white),
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(color: AppColors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildRecentCustomers() {
    final List<String> customers = ['Maman', 'Mariana', 'Jimanti', 'Sabdar'];
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: customers.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Column(
              children: [
                const CircleAvatar(radius: 20, backgroundColor: AppColors.lightGreen),
                const SizedBox(height: 4),
                Text(customers[index], style: const TextStyle(fontSize: 12)),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildRecentTransactions() {
    final List<Map<String, String>> transactions = [
      {'name': 'Mariana', 'kg': '0.7 kg', 'date': '10-10-2023'},
      {'name': 'Veronika', 'kg': '5 kg', 'date': '09-10-2023'},
    ];

    return Column(
      children: transactions.map((tx) {
        return ListTile(
          leading: const CircleAvatar(
            backgroundColor: AppColors.backgroundGreen,
            child: Icon(Icons.recycling, color: AppColors.primaryGreen),
          ),
          title: Text('Setor Sampah oleh ${tx['name']}'),
          subtitle: Text(tx['date']!),
          trailing: Text(tx['kg']!, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
        );
      }).toList(),
    );
  }
}