import 'package:flutter/material.dart';
import '../models/product_model.dart';

class WishlistProvider extends ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;
  int get totalItems => _items.length;

  // Add to wishlist
  void addItem(Product product) {
    if (!_items.any((item) => item.id == product.id)) {
      _items.add(product);
      notifyListeners();
      _saveToLocal();
    }
  }

  // Remove from wishlist
  void removeItem(String productId) {
    _items.removeWhere((item) => item.id == productId);
    notifyListeners();
    _saveToLocal();
  }

  // Check if in wishlist
  bool isInWishlist(String productId) {
    return _items.any((item) => item.id == productId);
  }

  // Toggle wishlist
  void toggleWishlist(Product product) {
    if (isInWishlist(product.id)) {
      removeItem(product.id);
    } else {
      addItem(product);
    }
  }

  // Clear wishlist
  void clearWishlist() {
    _items.clear();
    notifyListeners();
    _saveToLocal();
  }

  void _saveToLocal() {
    // Implement local storage save
  }
}