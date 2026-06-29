class ApiConstants {
  static const String baseUrl = 'https://api.shoply.com/v1';
  static const String imageBaseUrl = 'https://images.shoply.com';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  static const String forgotPassword = '/auth/forgot-password';

  // Product endpoints
  static const String products = '/products';
  static const String productDetails = '/products/';
  static const String featuredProducts = '/products/featured';
  static const String categories = '/categories';
  static const String productsByCategory = '/products/category/';
  static const String searchProducts = '/products/search';

  // Cart endpoints
  static const String cart = '/cart';
  static const String cartItem = '/cart/item';

  // Order endpoints
  static const String orders = '/orders';
  static const String orderDetails = '/orders/';

  // User endpoints
  static const String userProfile = '/user/profile';
  static const String userAddresses = '/user/addresses';
  static const String userWishlist = '/user/wishlist';

  // Payment endpoints
  static const String createOrder = '/payment/create-order';
  static const String verifyPayment = '/payment/verify';
}
