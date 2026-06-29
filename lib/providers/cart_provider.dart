import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/local/storage_service.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = false;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;

  // Get total items count
  int get totalItems => _items.length;

  // Get subtotal
  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  // Get total discount
  double get totalDiscount => _items.fold(
    0.0,
    (sum, item) =>
        sum +
        ((item.product.originalPrice - item.product.price) * item.quantity),
  );

  // Get shipping charges
  double get shippingCharges => subtotal > 499 ? 0 : 40;

  // Get total
  double get total => subtotal + shippingCharges;

  CartProvider() {
    loadFromLocal();
  }

  // Add item to cart
  void addItem({
    required Product product,
    required String color,
    required String size,
    int quantity = 1,
  }) {
    final existingIndex = _items.indexWhere(
      (item) =>
          item.product.id == product.id &&
          item.selectedColor == color &&
          item.selectedSize == size,
    );

    if (existingIndex != -1) {
      // Update quantity if exists
      _items[existingIndex].quantity += quantity;
    } else {
      // Add new item
      _items.add(
        CartItem(
          product: product,
          quantity: quantity,
          selectedColor: color,
          selectedSize: size,
        ),
      );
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

  // Remove at index
  void removeAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
      _saveToLocal();
    }
  }

  // Update quantity
  void updateQuantity(
    String productId,
    int newQuantity, {
    String? color,
    String? size,
  }) {
    final index = _items.indexWhere(
      (item) =>
          item.product.id == productId &&
          (color == null || item.selectedColor == color) &&
          (size == null || item.selectedSize == size),
    );

    if (index != -1) {
      if (newQuantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = newQuantity;
      }
      notifyListeners();
      _saveToLocal();
    }
  }

  // Update item quantity by index
  void updateQuantityByIndex(int index, int newQuantity) {
    if (index >= 0 && index < _items.length) {
      if (newQuantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = newQuantity;
      }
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

  // Check if product in cart
  bool isInCart(String productId) {
    return _items.any((item) => item.product.id == productId);
  }

  // Get item count for product
  int getItemCount(String productId) {
    final item = _items.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItem(
        product: Product(
          id: '',
          name: '',
          brand: '',
          description: '',
          price: 0,
          originalPrice: 0,
          discount: 0,
          rating: 0,
          reviews: 0,
          images: [],
          colors: [],
          sizes: [],
          category: '',
          subCategory: '',
          inStock: false,
          isFeatured: false,
          isOnSale: false,
          createdAt: DateTime.now(),
          warranty: '',
          returnPolicy: '',
        ),
        quantity: 0,
        selectedColor: '',
        selectedSize: '',
      ),
    );
    return item.quantity;
  }

  // Save to local storage
  void _saveToLocal() {
    try {
      final cartData = _items.map((item) => item.toJson()).toList();
      StorageService.saveCart('cart_items', cartData);
    } catch (e) {
      print('Error saving cart: $e');
    }
  }

  // Load from local storage
  void loadFromLocal() {
    try {
      final cartData = StorageService.getCart('cart_items');
      if (cartData != null && cartData is List) {
        _items = cartData.map((item) => CartItem.fromJson(item)).toList();
        notifyListeners();
      }
    } catch (e) {
      print('Error loading cart: $e');
    }
  }
}
