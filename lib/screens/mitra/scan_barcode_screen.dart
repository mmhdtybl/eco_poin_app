import 'package:flutter/material.dart';
import 'deposit_trash_screen.dart';

class ScanBarcodeScreen extends StatelessWidget {
  const ScanBarcodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _idController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Input ID Nasabah')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_search, size: 100, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              'Simulasi Scan: Masukkan ID Nasabah',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _idController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Contoh: Maman atau Mariana',
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_idController.text.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DepositTrashScreen(customerName: _idController.text),
                      ),
                    );
                  }
                },
                child: const Text('PROSES SETORAN'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}