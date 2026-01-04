import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';
import 'package:eco_poin_app/screens/common_widgets/custom_app_bar.dart';

class FinancialScreen extends StatelessWidget {
  const FinancialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Keuangan Mitra', showBackButton: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Kartu Saldo Kas
            _buildBalanceCard(),
            const SizedBox(height: 20),
            // Daftar Transaksi Keuangan
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Riwayat Kas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            _buildFinancialLogs(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primaryGreen,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.backgroundGreen,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primaryGreen.withOpacity(0.3)),
      ),
      child: Column(
        children: const [
          Text('Total Saldo Kas Toko', style: TextStyle(color: Colors.grey)),
          SizedBox(height: 5),
          Text('Rp5.430.000', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
        ],
      ),
    );
  }

  Widget _buildFinancialLogs() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(
            index % 2 == 0 ? Icons.arrow_downward : Icons.arrow_upward,
            color: index % 2 == 0 ? Colors.green : Colors.red,
          ),
          title: Text(index % 2 == 0 ? 'Pemasukan Setoran' : 'Biaya Operasional'),
          subtitle: const Text('12 Des 2025'),
          trailing: Text(
            index % 2 == 0 ? '+Rp50.000' : '-Rp15.000',
            style: TextStyle(fontWeight: FontWeight.bold, color: index % 2 == 0 ? Colors.green : Colors.red),
          ),
        );
      },
    );
  }
}