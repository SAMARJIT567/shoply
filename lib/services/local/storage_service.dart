// lib/services/local/storage_service.dart
import 'package:hive_flutter/hive_flutter.dart';
import 'cache_service.dart';

enum StorageBox {
  cart,
  wishlist,
  auth,
  settings,
}

class StorageService {
  static late Box _cartBox;
  static late Box _wishlistBox;
  static late Box _authBox;
  static late Box _settingsBox;
  
  static Future<void> init() async {
    await Hive.initFlutter();
    _cartBox = await Hive.openBox('cart');
    _wishlistBox = await Hive.openBox('wishlist');
    _authBox = await Hive.openBox('auth');
    _settingsBox = await Hive.openBox('settings');
    await CacheService.init();
  }
  
  static Box _getBox(StorageBox box) {
    switch (box) {
      case StorageBox.cart: return _cartBox;
      case StorageBox.wishlist: return _wishlistBox;
      case StorageBox.auth: return _authBox;
      case StorageBox.settings: return _settingsBox;
    }
  }

  // Generic methods
  static Future<void> save(String key, dynamic value, {StorageBox box = StorageBox.settings}) async {
    await _getBox(box).put(key, value);
  }
  
  static dynamic get(String key, {StorageBox box = StorageBox.settings, dynamic defaultValue}) {
    return _getBox(box).get(key, defaultValue: defaultValue);
  }
  
  static Future<void> delete(String key, {StorageBox box = StorageBox.settings}) async {
    await _getBox(box).delete(key);
  }
  
  static bool exists(String key, {StorageBox box = StorageBox.settings}) {
    return _getBox(box).containsKey(key);
  }

  static Future<void> clear(StorageBox box) async {
    await _getBox(box).clear();
  }

  // Auth specific
  static Future<void> saveToken(String token) async => await save('auth_token', token, box: StorageBox.auth);
  static String? getToken() => get('auth_token', box: StorageBox.auth) as String?;
  
  static Future<void> saveRefreshToken(String token) async => await save('refresh_token', token, box: StorageBox.auth);
  static String? getRefreshToken() => get('refresh_token', box: StorageBox.auth) as String?;

  static Future<void> saveUserData(Map<String, dynamic> userData) async => await save('user_data', userData, box: StorageBox.auth);
  static Map<String, dynamic>? getUserData() {
    final data = get('user_data', box: StorageBox.auth);
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  static bool isUserLoggedIn() => exists('auth_token', box: StorageBox.auth);

  static Future<void> clearAuthData() async => await clear(StorageBox.auth);

  // Settings specific
  static Future<void> setThemeMode(String mode) async => await save('theme_mode', mode, box: StorageBox.settings);
  static String getThemeMode() => get('theme_mode', box: StorageBox.settings, defaultValue: 'light') as String;

  static Future<void> setNotificationsEnabled(bool enabled) async => await save('notifications_enabled', enabled, box: StorageBox.settings);
  static bool getNotificationsEnabled() => get('notifications_enabled', box: StorageBox.settings, defaultValue: true) as bool;

  // Cart specific
  static List<dynamic> getAllCartItems() => _cartBox.values.toList();
  static Future<void> clearCart() async => await clear(StorageBox.cart);
  
  // Wishlist specific
  static List<dynamic> getAllWishlistItems() => _wishlistBox.values.toList();
  static Future<void> clearWishlist() async => await clear(StorageBox.wishlist);

  // Clear all
  static Future<void> clearAll() async {
    await Future.wait([
      _cartBox.clear(),
      _wishlistBox.clear(),
      _authBox.clear(),
      _settingsBox.clear(),
    ]);
  }
}
