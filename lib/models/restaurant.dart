
class Restaurant {
  final String? id;
  final String name;
  final String image;
  final double rating;
  final String address;

  Restaurant({
    this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.address,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['_id']?.toString(),
      name: (json['name'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
      rating: double.tryParse(
            (json['rating'] ?? 0.0).toString(),
          ) ??
          0.0,
      address: (json['address'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'name': name,
      'image': image,
      'rating': rating,
      'address': address,
    };
  }
}
