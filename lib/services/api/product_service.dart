import 'package:dio/dio.dart';
import 'api_client.dart';
import '../../models/product_model.dart';

class ProductService {
  final ApiClient _apiClient = ApiClient();

  // Get all products
  Future<List<Product>> getProducts({
    String? category,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _apiClient.get(
        '/products',
        queryParameters: {
          if (category != null) 'category': category,
          if (search != null) 'search': search,
          'page': page,
          'limit': limit,
        },
      );

      final data = response.data['data'] as List;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }

  // Get single product
  Future<Product> getProduct(String id) async {
    try {
      final response = await _apiClient.get('/products/$id');
      return Product.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  // Get featured products
  Future<List<Product>> getFeaturedProducts() async {
    try {
      final response = await _apiClient.get('/products/featured');
      final data = response.data['data'] as List;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }

  // Get products by category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await _apiClient.get(
        '/products/category/$category',
      );
      final data = response.data['data'] as List;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }

  // Search products
  Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await _apiClient.get(
        '/products/search',
        queryParameters: {'q': query},
      );
      final data = response.data['data'] as List;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }
}