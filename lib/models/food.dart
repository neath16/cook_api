class Food {
  final String? id;
  final String restaurantId;
  final String name;
  final double price;
  final String image;

  Food({
    this.id,
    required this.restaurantId,
    required this.name,
    required this.price,
    required this.image,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['_id']?.toString(),
      restaurantId: (json['restaurantId'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      price: double.tryParse((json['price'] ?? 0.0).toString()) ?? 0.0,
      image: (json['image'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'restaurantId': restaurantId,
      'name': name,
      'price': price,
      'image': image,
    };
  }
}
