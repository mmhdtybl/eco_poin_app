import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';

class DepositTrashScreen extends StatelessWidget {
  final String customerName;
  const DepositTrashScreen({super.key, required this.customerName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setor Sampah')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nasabah: $customerName", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Berat Sampah', suffixText: 'Kg'),
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField(
              items: const [DropdownMenuItem(child: Text("Plastik"), value: "plastik")],
              onChanged: (val) {},
              decoration: const InputDecoration(labelText: 'Kategori Sampah'),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () {}, child: const Text("SIMPAN SETORAN")),
            )
          ],
        ),
      ),
    );
  }
}