class CoffeeModel {
  final String id;
  final String name;
  final String type;
  final String imagePath;
  final double price;
  final double rating;
  final String description;

  CoffeeModel({
    required this.id,
    required this.name,
    required this.type,
    required this.imagePath,
    required this.price,
    required this.rating,
    required this.description,
  });

  factory CoffeeModel.fromJson(Map<String, dynamic> json) {
    String getSafeType() {
      if (json['ingredients'] != null &&
          (json['ingredients'] as List).isNotEmpty) {
        return (json['ingredients'] as List).first.toString();
      }
      return 'Signature Coffee';
    }

    double getSafePrice() {
      int id = int.tryParse(json['id'].toString()) ?? 1;
      return 3.5 + (id * 0.5);
    }

    return CoffeeModel(
      id: json['id'].toString(),
      name: json['title'] ?? 'Unknown Coffee',
      type: getSafeType(),
      imagePath: (json['image'] != null && json['image'].toString().isNotEmpty)
          ? json['image']
          : 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      price: getSafePrice(),
      rating: 4.2 + (getSafePrice() % 0.8),
      description:
          json['description'] ??
          'No description available for this delicious coffee.',
    );
  }
}
