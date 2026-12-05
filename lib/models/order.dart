class OrderItem {
  final String foodName;
  final double price;
  final int quantity;

  OrderItem({
    required this.foodName,
    required this.price,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      foodName: (json['foodName'] ?? '').toString(),
      price:
          double.tryParse(
            (json['price'] ?? 0.0).toString(),
          ) ??
          0.0,
      quantity:
          int.tryParse(
            (json['quantity'] ?? 1).toString(),
          ) ??
          1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'foodName': foodName,
      'price': price,
      'quantity': quantity,
    };
  }
}

class Order {
  final String? id;
  final String customerName;
  final String address;
  final List<OrderItem> items;
  final double totalPrice;
  final String status;

  Order({
    this.id,
    required this.customerName,
    required this.address,
    required this.items,
    required this.totalPrice,
    this.status = 'Pending',
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    final itemsList = json['items'] as List? ?? [];

    final parsedItems = itemsList.map((item) {
      return OrderItem.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();

    return Order(
      id: json['_id']?.toString(),
      customerName: (json['customerName'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      items: parsedItems,
      totalPrice:
          double.tryParse(
            (json['totalPrice'] ?? 0.0).toString(),
          ) ??
          0.0,
      status: (json['status'] ?? 'Pending').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'customerName': customerName,
      'address': address,
      'items': items.map((item) => item.toJson()).toList(),
      'totalPrice': totalPrice,
      'status': status,
    };
  }
}
