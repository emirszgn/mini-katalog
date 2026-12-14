class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final double price;
  final String imageUrl;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.specs,
  });

  // İndirdiğimiz görselin projedeki yolu
  String get imagePath => 'assets/images/${imageUrl.split('/').last}';

  String get priceText => '\$${price.toStringAsFixed(0)}';

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String,
      description: json['description'] as String,
      // "$2,499" metnini 2499 sayısına çevirir
      price: double.parse(
        (json['price'] as String).replaceAll(RegExp(r'[^0-9.]'), ''),
      ),
      imageUrl: json['image'] as String,
      specs: Map<String, String>.from(json['specs'] as Map),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tagline': tagline,
        'description': description,
        'price': priceText,
        'image': imageUrl,
        'specs': specs,
      };
}