class CustomerModel {
  final String id;
  final String name;
  final String email;
  final String profileImageUrl;
  final double totalBalance;    // Total Saldo Rupiah
  final double totalTrashWeight; // Total Berat Sampah (Kg)
  final String qrCodeId;        // ID untuk pemindaian barcode

  CustomerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImageUrl,
    required this.totalBalance,
    required this.totalTrashWeight,
    required this.qrCodeId,
  });

  // Factory constructor untuk membuat objek dari JSON (dari API)
  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      profileImageUrl: json['profile_image_url'] as String,
      // Pastikan data numerik dikonversi dengan aman
      totalBalance: (json['total_balance'] as num).toDouble(),
      totalTrashWeight: (json['total_trash_weight'] as num).toDouble(),
      qrCodeId: json['qr_code_id'] as String,
    );
  }

  // Metode sederhana untuk mengubah ke Map (misalnya saat mengirim ke API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profile_image_url': profileImageUrl,
      'total_balance': totalBalance,
      'total_trash_weight': totalTrashWeight,
      'qr_code_id': qrCodeId,
    };
  }
}