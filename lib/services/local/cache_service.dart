// lib/services/local/cache_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class CacheService {
  static final CacheService _instance = CacheService._internal();
  static late SharedPreferences _prefs;
  
  factory CacheService() => _instance;
  
  CacheService._internal();
  
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  // String methods
  static Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }
  
  static String? getString(String key) {
    return _prefs.getString(key);
  }
  
  // Int methods
  static Future<bool> setInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }
  
  static int? getInt(String key) {
    return _prefs.getInt(key);
  }
  
  // Double methods
  static Future<bool> setDouble(String key, double value) async {
    return await _prefs.setDouble(key, value);
  }
  
  static double? getDouble(String key) {
    return _prefs.getDouble(key);
  }
  
  // Bool methods
  static Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }
  
  static bool? getBool(String key) {
    return _prefs.getBool(key);
  }
  
  // String List methods
  static Future<bool> setStringList(String key, List<String> value) async {
    return await _prefs.setStringList(key, value);
  }
  
  static List<String>? getStringList(String key) {
    return _prefs.getStringList(key);
  }
  
  // Delete methods
  static Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }
  
  static Future<void> clear() async {
    await _prefs.clear();
  }
  
  // Check if key exists
  static bool containsKey(String key) {
    return _prefs.containsKey(key);
  }
  
  // Get all keys
  static Set<String> getKeys() {
    return _prefs.getKeys();
  }
  
  // Generic save with JSON
  static Future<bool> saveJson(String key, Map<String, dynamic> json) async {
    try {
      final jsonString = json.toString();
      return await setString(key, jsonString);
    } catch (e) {
      return false;
    }
  }
  
  static Map<String, dynamic>? getJson(String key) {
    try {
      final jsonString = getString(key);
      if (jsonString == null) return null;
      return Map<String, dynamic>.from(jsonString as Map);
    } catch (e) {
      return null;
    }
  }
  
  // Generic save with list of JSON
  static Future<bool> saveJsonList(String key, List<Map<String, dynamic>> jsonList) async {
    try {
      final jsonString = jsonList.toString();
      return await setString(key, jsonString);
    } catch (e) {
      return false;
    }
  }
  
  static List<Map<String, dynamic>>? getJsonList(String key) {
    try {
      final jsonString = getString(key);
      if (jsonString == null) return null;
      return List<Map<String, dynamic>>.from(jsonString as List);
    } catch (e) {
      return null;
    }
  }
}