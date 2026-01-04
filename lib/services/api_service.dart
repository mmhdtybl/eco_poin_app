import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:eco_poin_app/models/customer_model.dart';
import 'package:eco_poin_app/models/product_model.dart';

class ApiService {
  bool useDummyData = true;

  // Menambahkan kembali metode login yang hilang
  Future<bool> login(String username, String password) async {
    if (useDummyData) {
      await Future.delayed(const Duration(seconds: 1));
      // Simulasi: Berhasil login jika field tidak kosong
      return username.isNotEmpty && password.isNotEmpty; 
    }
    return false;
  }

  Future<List<CustomerModel>> getCustomers() async {
    final String response = await rootBundle.loadString('assets/data/customers.json');
    final data = json.decode(response);
    final List<dynamic> jsonList = data['data'];
    return jsonList.map((json) => CustomerModel.fromJson(json)).toList();
  }

  Future<List<ProductModel>> getProducts() async {
    final String response = await rootBundle.loadString('assets/data/products.json');
    final data = json.decode(response);
    final List<dynamic> jsonList = data['data'];
    return jsonList.map((json) => ProductModel.fromJson(json)).toList();
  }
}