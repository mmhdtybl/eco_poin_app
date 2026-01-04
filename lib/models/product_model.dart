class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price; // Harga per unit (e.g., per Kg)
  final String unit; // e.g., 'Kg', 'Bungkus', 'Pcs'
  final String imageUrl;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.unit,
    required this.imageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      unit: json['unit'] as String,
      imageUrl: json['image_url'] as String,
    );
  }
}