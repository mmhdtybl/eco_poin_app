import 'package:flutter/material.dart';
import 'package:eco_poin_app/models/financial_model.dart';
// Asumsi API Service memiliki metode getFinancialSummary dan getFinancialTransactions

class FinancialProvider with ChangeNotifier {
  double _totalIncome = 0.0;
  double _totalExpense = 0.0;
  List<FinancialModel> _transactions = [];
  bool _isLoading = false;

  double get totalBalance => _totalIncome - _totalExpense;
  List<FinancialModel> get transactions => _transactions;
  bool get isLoading => _isLoading;

  Future<void> fetchFinancialData() async {
    _isLoading = true;
    notifyListeners();
    
    // TODO: Panggil ApiService untuk mendapatkan ringkasan dan daftar transaksi
    await Future.delayed(const Duration(seconds: 1)); // Placeholder delay

    // Placeholder data (Ganti dengan data dari API)
    _totalIncome = 12075000.00;
    _totalExpense = 4805000.00;
    _transactions = [
      FinancialModel(id: 'f1', description: 'Jual Maggot', amount: 500000.0, isIncome: true, date: DateTime.now().subtract(const Duration(days: 5))),
      FinancialModel(id: 'f2', description: 'Beli Karung', amount: 150000.0, isIncome: false, date: DateTime.now().subtract(const Duration(days: 4))),
    ];

    _isLoading = false;
    notifyListeners();
  }
  
  Future<bool> addFinancialEntry({
    required double amount, 
    required String description, 
    required bool isIncome
  }) async {
    // TODO: Panggil ApiService untuk menambah data keuangan
    await Future.delayed(const Duration(milliseconds: 500)); // Placeholder delay

    if (isIncome) {
      _totalIncome += amount;
    } else {
      _totalExpense += amount;
    }
    
    // Tambahkan ke daftar (simulasi)
    _transactions.insert(0, FinancialModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(), 
      description: description, 
      amount: amount, 
      isIncome: isIncome, 
      date: DateTime.now()
    ));

    notifyListeners();
    return true;
  }
}