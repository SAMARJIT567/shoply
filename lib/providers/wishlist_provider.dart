import 'package:flutter/material.dart';

class WishlistItem {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double originalPrice;
  final String image;
  final double rating;
  final int reviews;
  final String discount;
  
  WishlistItem({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.discount,
  });
}

class WishlistProvider extends ChangeNotifier {
  List<WishlistItem> _items = [];
  
  List<WishlistItem> get items => _items;
  int get totalItems => _items.length;
  
  void addItem(WishlistItem item) {
    if (!_items.any((i) => i.id == item.id)) {
      _items.add(item);
      notifyListeners();
    }
  }
  
  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
  
  bool isInWishlist(String id) {
    return _items.any((item) => item.id == id);
  }
  
  void toggleWishlist(WishlistItem item) {
    if (isInWishlist(item.id)) {
      removeItem(item.id);
    } else {
      addItem(item);
    }
  }
  
  void clearWishlist() {
    _items.clear();
    notifyListeners();
  }
}