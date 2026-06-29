import 'package:dio/dio.dart';
import 'api_client.dart';
import '../../models/user_model.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient();

  // Login
  Future<User> login(String email, String password) async {
    try {
      final response = await _apiClient.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      // Save token
      final token = response.data['token'];
      await _saveToken(token);

      return User.fromJson(response.data['user']);
    } catch (e) {
      rethrow;
    }
  }

  // Register
  Future<User> register(User user, String password) async {
    try {
      final response = await _apiClient.post(
        '/auth/register',
        data: {...user.toJson(), 'password': password},
      );

      final token = response.data['token'];
      await _saveToken(token);

      return User.fromJson(response.data['user']);
    } catch (e) {
      rethrow;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/logout');
      await _clearToken();
    } catch (e) {
      rethrow;
    }
  }

  // Get current user
  Future<User> getCurrentUser() async {
    try {
      final response = await _apiClient.get('/auth/me');
      return User.fromJson(response.data['user']);
    } catch (e) {
      rethrow;
    }
  }

  // Save token
  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  // Clear token
  Future<void> _clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }
}
