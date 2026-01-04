import 'package:flutter/material.dart';
import 'package:eco_poin_app/models/product_model.dart';
import 'package:eco_poin_app/services/api_service.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<ProductModel> _products = [];
  bool _isLoading = false;

  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await _apiService.getProducts();
    } catch (e) {
      // Handle error
      _products = [];
    }

    _isLoading = false;
    notifyListeners();
  }
  
  // Metode untuk mencari produk berdasarkan ID
  ProductModel? getProductById(String id) {
    return _products.firstWhere((p) => p.id == id);
  }
}