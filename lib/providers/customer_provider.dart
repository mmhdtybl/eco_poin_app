import 'package:flutter/material.dart';
import 'package:eco_poin_app/models/customer_model.dart';
import 'package:eco_poin_app/services/api_service.dart';

class CustomerProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<CustomerModel> _customers = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<CustomerModel> get customers => _customers;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchCustomers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _customers = await _apiService.getCustomers();
    } catch (e) {
      _errorMessage = 'Gagal memuat data nasabah: $e';
      _customers = [];
    }

    _isLoading = false;
    notifyListeners();
  }
  
  // Metode untuk mencari nasabah berdasarkan ID QR Code saat di layar Scan Barcode
  CustomerModel? findCustomerByQrId(String qrId) {
    // Ini akan memanggil API Service di implementasi sebenarnya
    // Untuk contoh, kita cari di daftar yang sudah ada:
    return _customers.firstWhere(
      (c) => c.qrCodeId == qrId,
      orElse: () => throw Exception('Nasabah tidak ditemukan'),
    );
  }
}