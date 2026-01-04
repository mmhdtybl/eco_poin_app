class FinancialModel {
  final String id;
  final String description;
  final double amount;
  final bool isIncome; // true jika pemasukan, false jika pengeluaran
  final DateTime date;

  FinancialModel({
    required this.id,
    required this.description,
    required this.amount,
    required this.isIncome,
    required this.date,
  });

  factory FinancialModel.fromJson(Map<String, dynamic> json) {
    return FinancialModel(
      id: json['id'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      // Logika penentuan isIncome
      isIncome: json['type'] == 'INCOME',
      date: DateTime.parse(json['date'] as String),
    );
  }
}