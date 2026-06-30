import 'package:shoply/models/user_model.dart';

class Order {
  final String id;
  final List<OrderItem> items;
  final double subtotal;
  final double discount;
  final double shipping;
  final double codCharges;
  final double total;
  final String status;
  final DateTime orderDate;
  final DateTime? deliveryDate;
  final String paymentMethod;
  final Address shippingAddress;
  final String orderNumber;

  Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.shipping,
    required this.codCharges,
    required this.total,
    required this.status,
    required this.orderDate,
    this.deliveryDate,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.orderNumber,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      items:
          (json['items'] as List?)
              ?.map((e) => OrderItem.fromJson(e))
              .toList() ??
          [],
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      discount: (json['discount'] ?? 0).toDouble(),
      shipping: (json['shipping'] ?? 0).toDouble(),
      codCharges: (json['codCharges'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      orderDate: DateTime.parse(
        json['orderDate'] ?? DateTime.now().toIso8601String(),
      ),
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.parse(json['deliveryDate'])
          : null,
      paymentMethod: json['paymentMethod'] ?? '',
      shippingAddress: Address.fromJson(json['shippingAddress'] ?? {}),
      orderNumber: json['orderNumber'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((e) => e.toJson()).toList(),
      'subtotal': subtotal,
      'discount': discount,
      'shipping': shipping,
      'codCharges': codCharges,
      'total': total,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
      'deliveryDate': deliveryDate?.toIso8601String(),
      'paymentMethod': paymentMethod,
      'shippingAddress': shippingAddress.toJson(),
      'orderNumber': orderNumber,
    };
  }
}

class OrderItem {
  final String productId;
  final String name;
  final String brand;
  final double price;
  final double originalPrice;
  final int quantity;
  final String selectedColor;
  final String selectedSize;
  final String image;

  OrderItem({
    required this.productId,
    required this.name,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.quantity,
    required this.selectedColor,
    required this.selectedSize,
    required this.image,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'] ?? '',
      name: json['name'] ?? '',
      brand: json['brand'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: (json['originalPrice'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
      selectedColor: json['selectedColor'] ?? '',
      selectedSize: json['selectedSize'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'brand': brand,
      'price': price,
      'originalPrice': originalPrice,
      'quantity': quantity,
      'selectedColor': selectedColor,
      'selectedSize': selectedSize,
      'image': image,
    };
  }
}
