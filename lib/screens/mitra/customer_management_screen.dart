import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';

class CustomerManagementScreen extends StatelessWidget {
  const CustomerManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Dummy Nasabah
    final List<Map<String, String>> customers = [
      {'name': 'Maman', 'id': 'NSB-001', 'balance': 'Rp 150.000'},
      {'name': 'Mariana', 'id': 'NSB-002', 'balance': 'Rp 85.000'},
      {'name': 'Jimanti', 'id': 'NSB-003', 'balance': 'Rp 42.500'},
      {'name': 'Sabdar', 'id': 'NSB-004', 'balance': 'Rp 12.000'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Nasabah'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: customers.length,
        itemBuilder: (context, index) {
          final customer = customers[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.backgroundGreen,
                child: Text(
                  customer['name']![0], // Huruf depan nama
                  style: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                customer['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('ID: ${customer['id']}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    customer['balance']!,
                    style: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
                  ),
                  const Text('Saldo', style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
              onTap: () {
                // Logika untuk melihat detail atau edit nasabah
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCustomerDialog(context),
        backgroundColor: AppColors.primaryGreen,
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
    );
  }

  // Dialog untuk tambah nasabah baru
  void _showAddCustomerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Nasabah Baru'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            TextField(decoration: InputDecoration(labelText: 'Nama Lengkap')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Nomor Telepon/ID')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('BATAL', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryGreen),
            child: const Text('SIMPAN'),
          ),
        ],
      ),
    );
  }
}