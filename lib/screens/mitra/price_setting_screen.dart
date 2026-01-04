import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';

class PriceSettingScreen extends StatelessWidget {
  const PriceSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan Harga')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildPriceCard('NON-REKA', 'Rp. 0'),
            _buildPriceCard('Umum', 'Rp. 500'),
            _buildPriceCard('Petani', 'Rp. 1.000'),
            const Spacer(),
            const Divider(),
            const TextField(decoration: InputDecoration(labelText: 'Bukan Harga (Kg)')),
            const SizedBox(height: 10),
            const TextField(decoration: InputDecoration(labelText: 'Harga (Rp.)')),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryGreen),
                child: const Text('TAMBAH'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceCard(String type, String price) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(type, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$price /Kg'),
        trailing: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.edit, color: Colors.amber),
            SizedBox(width: 10),
            Icon(Icons.delete, color: Colors.red),
          ],
        ),
      ),
    );
  }
}