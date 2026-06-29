import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = false;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;

  // Get total items count
  int get totalItems => _items.length;

  // Get subtotal
  double get subtotal => _items.fold(
    0.0,
        (sum, item) => sum + item.totalPrice,
  );

  // Get total discount
  double get totalDiscount => _items.fold(
    0.0,
        (sum, item) => sum + ((item.product.originalPrice - item.product.price) * item.quantity),
  );

  // Get shipping charges
  double get shippingCharges => subtotal > 499 ? 0 : 40;

  // Get total
  double get total => subtotal + shippingCharges;

  // Add item to cart
  void addItem({
    required Product product,
    required String color,
    required String size,
    int quantity = 1,
  }) {
    final existingItem = _items.firstWhere(
          (item) =>
      item.product.id == product.id &&
          item.selectedColor == color &&
          item.selectedSize == size,
      orElse: () => CartItem(
        product: product,
        quantity: 0,
        selectedColor: color,
        selectedSize: size,
      ),
    );

    if (existingItem.quantity > 0) {
      // Update quantity if exists
      existingItem.quantity += quantity;
    } else {
      // Add new item
      _items.add(CartItem(
        product: product,
        quantity: quantity,
        selectedColor: color,
        selectedSize: size,
      ));
    }

    notifyListeners();
    _saveToLocal();
  }

  // Remove item from cart
  void removeItem(String productId, {String? color, String? size}) {
    _items.removeWhere(
          (item) =>
      item.product.id == productId &&
          (color == null || item.selectedColor == color) &&
          (size == null || item.selectedSize == size),
    );
    notifyListeners();
    _saveToLocal();
  }

  // Update quantity
  void updateQuantity(String productId, int newQuantity, {String? color, String? size}) {
    final item = _items.firstWhere(
          (item) =>
      item.product.id == productId &&
          (color == null || item.selectedColor == color) &&
          (size == null || item.selectedSize == size),
    );

    if (newQuantity <= 0) {
      removeItem(productId, color: color, size: size);
    } else {
      item.quantity = newQuantity;
      notifyListeners();
      _saveToLocal();
    }
  }

  // Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
    _saveToLocal();
  }

  // Load from local storage
  void _saveToLocal() {
    // Implement local storage save
  }

  void loadFromLocal() {
    // Implement local storage load
  }
}