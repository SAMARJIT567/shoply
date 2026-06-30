import 'package:flutter/material.dart';

class User {
  final String name;
  final String email;
  final String phone;
  final String? avatar;
  
  User({
    required this.name,
    required this.email,
    required this.phone,
    this.avatar,
  });
}

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isAuthenticated = false;
  bool _isLoading = false;
  
  User? get user => _user;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    if (email == 'test@example.com' && password == 'Password123') {
      _user = User(
        name: 'Samarjit Kashyap',
        email: email,
        phone: '+91 91234 56789',
      );
      _isAuthenticated = true;
      _isLoading = false;
      notifyListeners();
      return true;
    }
    
    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> register(String name, String email, String phone, String password) async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    _user = User(
      name: name,
      email: email,
      phone: phone,
    );
    _isAuthenticated = true;
    _isLoading = false;
    notifyListeners();
    return true;
  }
  
  void logout() {
    _user = null;
    _isAuthenticated = false;
    notifyListeners();
  }
}
