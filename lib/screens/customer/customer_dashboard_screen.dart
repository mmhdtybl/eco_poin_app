import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eco_poin_app/config/app_colors.dart';
import 'package:eco_poin_app/providers/auth_provider.dart';
import 'package:eco_poin_app/screens/common_widgets/bottom_navigation_bar.dart';
import 'package:eco_poin_app/screens/mitra/transaction_screen.dart'; 
import 'package:eco_poin_app/screens/mitra/financial_screen.dart'; 
import 'package:eco_poin_app/screens/profile/settings_screen.dart'; 
import 'package:eco_poin_app/screens/mitra/scan_barcode_screen.dart';
import 'package:eco_poin_app/screens/profile/profile_screen.dart';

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
    // MENGAMBIL DATA DARI PROVIDER
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Welcome', style: TextStyle(color: AppColors.grey)),
                      Text(
                        // MENAMPILKAN USERNAME SECARA DINAMIS
                        'Mitra ${authProvider.displayName}', 
                        style: const TextStyle(
                          fontSize: 20, 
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
                      backgroundColor: Color(0xFF2E7D32),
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

  // Widget pendukung tetap sama seperti sebelumnya...
  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Total Pemasukan', style: TextStyle(color: Colors.white, fontSize: 16)),
          const Text(
            'Rp12.075.000,00', 
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.white24, height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildQuickBtn(Icons.compare_arrows, 'Transaksi', () => onNavClick(1)),
              _buildQuickBtn(Icons.account_balance_wallet, 'Keuangan', () => onNavClick(3)),
              _buildQuickBtn(Icons.settings, 'Pengaturan', () => onNavClick(4)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickBtn(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(backgroundColor: Colors.white24, child: Icon(icon, color: Colors.white)),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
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
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 15),
          child: Column(
            children: [
              const CircleAvatar(radius: 20, backgroundColor: Color(0xFFE8F5E9)),
              Text(customers[index], style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentTransactions() {
    return Column(
      children: [
        ListTile(
          leading: const CircleAvatar(backgroundColor: Color(0xFFE8F5E9), child: Icon(Icons.recycling, color: Color(0xFF2E7D32))),
          title: const Text('Setor Sampah oleh Mariana'),
          subtitle: const Text('10-10-2023'),
          trailing: const Text('0.7 kg', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
        ),
      ],
    );
  }
}