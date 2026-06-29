import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/api/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  bool _isAuthenticated = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;

  final AuthService _authService = AuthService();

  AuthProvider() {
    _loadUser();
  }

  // Login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await _authService.login(email, password);
      _user = user;
      _isAuthenticated = true;
      await _saveUser(user);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Register
  Future<bool> register(User user, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final newUser = await _authService.register(user, password);
      _user = newUser;
      _isAuthenticated = true;
      await _saveUser(newUser);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _user = null;
    _isAuthenticated = false;
    await _clearUser();
    notifyListeners();
  }

  // Save user to local storage
  Future<void> _saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', user.toJson().toString());
    await prefs.setBool('is_authenticated', true);
  }

  // Load user from local storage
  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString('user');
    final isAuthenticated = prefs.getBool('is_authenticated') ?? false;

    if (userString != null && isAuthenticated) {
      // Parse user from JSON
      // _user = User.fromJson(jsonDecode(userString));
      _isAuthenticated = true;
      notifyListeners();
    }
  }

  // Clear user from local storage
  Future<void> _clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    await prefs.setBool('is_authenticated', false);
  }
}
