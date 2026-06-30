import '../local/storage_service.dart';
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

      final userData = response.data['user'];
      final token = response.data['token'];
      final refreshToken = response.data['refreshToken'];

      // Save to local storage
      await StorageService.saveToken(token);
      if (refreshToken != null) {
        await StorageService.saveRefreshToken(refreshToken);
      }
      await StorageService.saveUserData(userData);

      return User.fromJson(userData);
    } catch (e) {
      rethrow;
    }
  }

  // Register
  Future<User> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
        },
      );

      final userData = response.data['user'];
      final token = response.data['token'];

      await StorageService.saveToken(token);
      await StorageService.saveUserData(userData);

      return User.fromJson(userData);
    } catch (e) {
      rethrow;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/logout');
    } finally {
      await StorageService.clearAuthData();
    }
  }

  // Get current user profile
  Future<User> getCurrentUser() async {
    try {
      final response = await _apiClient.get('/auth/me');
      final userData = response.data['user'];
      await StorageService.saveUserData(userData);
      return User.fromJson(userData);
    } catch (e) {
      rethrow;
    }
  }

  // Update profile
  Future<User> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.patch('/auth/profile', data: data);
      final userData = response.data['user'];
      await StorageService.saveUserData(userData);
      return User.fromJson(userData);
    } catch (e) {
      rethrow;
    }
  }

  // Check if logged in
  bool isLoggedIn() => StorageService.isUserLoggedIn();
}
