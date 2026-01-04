import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';

class TransactionScreen extends StatelessWidget {
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Setoran')),
      body: ListView.builder(
        itemCount: 10, // Simulasi 10 data
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.backgroundGreen,
                child: Icon(Icons.shopping_basket, color: AppColors.primaryGreen),
              ),
              title: Text('Nasabah: ${index % 2 == 0 ? "Maman" : "Mariana"}'),
              subtitle: Text('1${index + 1} Desember 2025 - Plastik'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('${(index + 1) * 1.5} Kg', 
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  const Text('Berhasil', style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}