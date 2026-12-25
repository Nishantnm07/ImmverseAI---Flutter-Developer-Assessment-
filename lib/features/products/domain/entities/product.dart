class Product {
  final int id;
  final String title, description, category, thumbnail;
  final double price, rating, discountPercentage;
  final int stock;
  final List<String> images;
  final List<Map<String, dynamic>> reviews;

  const Product({
      required this.id,
      required this.title,
      required this.description,
      required this.category,
      required this.thumbnail,
      required this.price,
      required this.rating,
      required this.discountPercentage,
      required this.stock,
      required this.images,
      required this.reviews});

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as int,
        title: json['title']?.toString() ?? '',
        description: json['description']?.toString() ?? '',
        category: json['category']?.toString() ?? '',
        thumbnail: json['thumbnail']?.toString() ?? '',
        price: (json['price'] as num? ?? 0).toDouble(),
        rating: (json['rating'] as num? ?? 0).toDouble(),
        discountPercentage:
            (json['discountPercentage'] as num? ?? 0).toDouble(),
        stock: json['stock'] as int? ?? 0,
        images:
            (json['images'] as List? ?? []).map((e) => e.toString()).toList(),
        reviews: (json['reviews'] as List? ?? [])
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList(),
      );
}
