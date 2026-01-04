import 'package:flutter/material.dart';
import 'package:eco_poin_app/config/app_colors.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Dummy Produk
    final List<Map<String, String>> products = [
      {'name': 'Maggot Kering', 'price': 'Rp 25.000', 'unit': '/ 100gr'},
      {'name': 'Pupuk Organik', 'price': 'Rp 15.000', 'unit': '/ kg'},
      {'name': 'Eco Enzyme', 'price': 'Rp 45.000', 'unit': '/ botol'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Beli Produk Eco')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Placeholder Gambar
                Container(height: 120, color: Colors.grey[300], child: const Center(child: Icon(Icons.image, size: 50))),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(
                        product['price']!,
                        style: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
                      ),
                      Text(product['unit']!, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    ),
                    child: const Text('BELI', style: TextStyle(fontSize: 12)),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}