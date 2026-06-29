class Product {
  final String id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final double originalPrice;
  final double discount;
  final double rating;
  final int reviews;
  final List<String> images;
  final List<String> colors;
  final List<String> sizes;
  final String category;
  final String subCategory;
  final bool inStock;
  final bool isFeatured;
  final bool isOnSale;
  final DateTime createdAt;
  final String warranty;
  final String returnPolicy;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.rating,
    required this.reviews,
    required this.images,
    required this.colors,
    required this.sizes,
    required this.category,
    required this.subCategory,
    required this.inStock,
    required this.isFeatured,
    required this.isOnSale,
    required this.createdAt,
    required this.warranty,
    required this.returnPolicy,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      brand: json['brand'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: (json['originalPrice'] ?? 0).toDouble(),
      discount: (json['discount'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      reviews: json['reviews'] ?? 0,
      images: List<String>.from(json['images'] ?? []),
      colors: List<String>.from(json['colors'] ?? []),
      sizes: List<String>.from(json['sizes'] ?? []),
      category: json['category'] ?? '',
      subCategory: json['subCategory'] ?? '',
      inStock: json['inStock'] ?? true,
      isFeatured: json['isFeatured'] ?? false,
      isOnSale: json['isOnSale'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      warranty: json['warranty'] ?? '',
      returnPolicy: json['returnPolicy'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'description': description,
      'price': price,
      'originalPrice': originalPrice,
      'discount': discount,
      'rating': rating,
      'reviews': reviews,
      'images': images,
      'colors': colors,
      'sizes': sizes,
      'category': category,
      'subCategory': subCategory,
      'inStock': inStock,
      'isFeatured': isFeatured,
      'isOnSale': isOnSale,
      'createdAt': createdAt.toIso8601String(),
      'warranty': warranty,
      'returnPolicy': returnPolicy,
    };
  }

  Product copyWith({
    String? id,
    String? name,
    String? brand,
    String? description,
    double? price,
    double? originalPrice,
    double? discount,
    double? rating,
    int? reviews,
    List<String>? images,
    List<String>? colors,
    List<String>? sizes,
    String? category,
    String? subCategory,
    bool? inStock,
    bool? isFeatured,
    bool? isOnSale,
    DateTime? createdAt,
    String? warranty,
    String? returnPolicy,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      description: description ?? this.description,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      discount: discount ?? this.discount,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      images: images ?? this.images,
      colors: colors ?? this.colors,
      sizes: sizes ?? this.sizes,
      category: category ?? this.category,
      subCategory: subCategory ?? this.subCategory,
      inStock: inStock ?? this.inStock,
      isFeatured: isFeatured ?? this.isFeatured,
      isOnSale: isOnSale ?? this.isOnSale,
      createdAt: createdAt ?? this.createdAt,
      warranty: warranty ?? this.warranty,
      returnPolicy: returnPolicy ?? this.returnPolicy,
    );
  }
}

class CartItem {
  final Product product;
  int quantity;
  String selectedColor;
  String selectedSize;

  CartItem({
    required this.product,
    this.quantity = 1,
    required this.selectedColor,
    required this.selectedSize,
  });

  double get totalPrice => product.price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'selectedColor': selectedColor,
      'selectedSize': selectedSize,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
      selectedColor: json['selectedColor'] ?? '',
      selectedSize: json['selectedSize'] ?? '',
    );
  }
}

class Order {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double discount;
  final double shipping;
  final double total;
  final String status;
  final DateTime orderDate;
  final DateTime? deliveryDate;
  final String paymentMethod;
  final Address shippingAddress;

  Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.shipping,
    required this.total,
    required this.status,
    required this.orderDate,
    this.deliveryDate,
    required this.paymentMethod,
    required this.shippingAddress,
  });

// Add fromJson and toJson methods
}

class Address {
  final String id;
  final String name;
  final String phone;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String pincode;
  final bool isDefault;

  Address({
    required this.id,
    required this.name,
    required this.phone,
    required this.addressLine1,
    this.addressLine2 = '',
    required this.city,
    required this.state,
    required this.pincode,
    this.isDefault = false,
  });

// Add fromJson and toJson methods
}