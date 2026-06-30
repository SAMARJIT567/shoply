// lib/models/cart_model.dart
class CartItem {
  final String id;
  final String productId;
  final String name;
  final String brand;
  final double price;
  final double originalPrice;
  final String image;
  final String color;
  final String size;
  final int quantity;
  final bool inStock;
  
  CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.image,
    required this.color,
    required this.size,
    this.quantity = 1,
    this.inStock = true,
  });
  
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      name: json['name'] ?? '',
      brand: json['brand'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: (json['originalPrice'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      color: json['color'] ?? '',
      size: json['size'] ?? '',
      quantity: json['quantity'] ?? 1,
      inStock: json['inStock'] ?? true,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'name': name,
      'brand': brand,
      'price': price,
      'originalPrice': originalPrice,
      'image': image,
      'color': color,
      'size': size,
      'quantity': quantity,
      'inStock': inStock,
    };
  }
  
  CartItem copyWith({
    String? id,
    String? productId,
    String? name,
    String? brand,
    double? price,
    double? originalPrice,
    String? image,
    String? color,
    String? size,
    int? quantity,
    bool? inStock,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      image: image ?? this.image,
      color: color ?? this.color,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
      inStock: inStock ?? this.inStock,
    );
  }
  
  double get totalPrice => price * quantity;
  double get totalOriginalPrice => originalPrice * quantity;
  double get discount => (originalPrice - price) * quantity;
  double get discountPercentage => originalPrice > 0 
      ? ((originalPrice - price) / originalPrice) * 100 
      : 0;
}

class CartSummary {
  final int itemCount;
  final double subtotal; // Sale price total
  final double discount; // Total savings
  final double shippingCharges;
  final double total;
  
  CartSummary({
    required this.itemCount,
    required this.subtotal,
    required this.discount,
    required this.shippingCharges,
    required this.total,
  });
  
  factory CartSummary.fromCartItems(List<CartItem> items, {double shippingThreshold = 499}) {
    final itemCount = items.fold(0, (sum, item) => sum + item.quantity);
    final subtotal = items.fold(0.0, (sum, item) => sum + item.totalPrice);
    final totalOriginalPrice = items.fold(0.0, (sum, item) => sum + item.totalOriginalPrice);
    final discount = totalOriginalPrice - subtotal;
    final shippingCharges = (subtotal > 0 && subtotal < shippingThreshold) ? 40.0 : 0.0;
    final total = subtotal + shippingCharges;
    
    return CartSummary(
      itemCount: itemCount,
      subtotal: subtotal,
      discount: discount,
      shippingCharges: shippingCharges,
      total: total,
    );
  }
}
