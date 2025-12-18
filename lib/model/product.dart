class Product {
  int id;
  String title;
  String description;
  String thumbnail;
  dynamic price;
  double rating;
  int stock;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.price,
    required this.rating,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      price: json['price'] ?? 0,
      rating: double.tryParse(json['rating'].toString()) ?? 0.0,
      stock: json['stock'] ?? 0,
    );
  }
}
