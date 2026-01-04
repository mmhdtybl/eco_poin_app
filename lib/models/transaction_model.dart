class TransactionModel {
  final String id;
  final String customerId;
  final String customerName;
  final String transactionType; // e.g., 'SETOR_SAMPAH', 'PENARIKAN_SALDO'
  final double weightKg;
  final double valueRp;
  final DateTime date;

  TransactionModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.transactionType,
    required this.weightKg,
    required this.valueRp,
    required this.date,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      customerId: json['customer_id'] as String,
      customerName: json['customer_name'] as String,
      transactionType: json['transaction_type'] as String,
      weightKg: (json['weight_kg'] as num).toDouble(),
      valueRp: (json['value_rp'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
    );
  }
}