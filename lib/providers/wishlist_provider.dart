import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/local/storage_service.dart';

class WishlistProvider extends ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;
  int get totalItems => _items.length;

  WishlistProvider() {
    loadFromLocal();
  }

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

  // Remove at index
  void removeAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
      _saveToLocal();
    }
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

  // Move all to cart (returns items to add)
  List<Product> moveAllToCart() {
    final itemsToMove = List<Product>.from(_items);
    _items.clear();
    notifyListeners();
    _saveToLocal();
    return itemsToMove;
  }

  // Save to local storage
  void _saveToLocal() {
    try {
      final wishlistData = _items.map((item) => item.toJson()).toList();
      StorageService.saveWishlist('wishlist_items', wishlistData);
    } catch (e) {
      print('Error saving wishlist: $e');
    }
  }

  // Load from local storage
  void loadFromLocal() {
    try {
      final wishlistData = StorageService.getWishlist('wishlist_items');
      if (wishlistData != null && wishlistData is List) {
        _items = wishlistData.map((item) => Product.fromJson(item)).toList();
        notifyListeners();
      }
    } catch (e) {
      print('Error loading wishlist: $e');
    }
  }
}
