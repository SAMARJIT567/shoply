import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late Box _settingsBox;
  static late Box _cartBox;
  static late Box _wishlistBox;
  static late Box _authBox;

  static Future<void> init() async {
    _settingsBox = await Hive.openBox('settings');
    _cartBox = await Hive.openBox('cart');
    _wishlistBox = await Hive.openBox('wishlist');
    _authBox = await Hive.openBox('auth');
  }

  // Settings box operations
  static Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  static dynamic getSetting(String key) {
    return _settingsBox.get(key);
  }

  // Cart operations
  static Future<void> saveCart(String key, dynamic value) async {
    await _cartBox.put(key, value);
  }

  static dynamic getCart(String key) {
    return _cartBox.get(key);
  }

  static Future<void> clearCart() async {
    await _cartBox.clear();
  }

  // Wishlist operations
  static Future<void> saveWishlist(String key, dynamic value) async {
    await _wishlistBox.put(key, value);
  }

  static dynamic getWishlist(String key) {
    return _wishlistBox.get(key);
  }

  static Future<void> clearWishlist() async {
    await _wishlistBox.clear();
  }

  // Auth operations
  static Future<void> saveAuth(String key, dynamic value) async {
    await _authBox.put(key, value);
  }

  static dynamic getAuth(String key) {
    return _authBox.get(key);
  }

  static Future<void> clearAuth() async {
    await _authBox.clear();
  }
}
