// lib/config/app_config.dart
class AppConfig {
  static const String appName = 'Shoply';
  static const String appVersion = '1.0.0';
  static const String apiBaseUrl = 'https://api.shoply.com/v1';
  static const String imageBaseUrl = 'https://images.shoply.com';
  
  // Feature flags
  static const bool enableAnalytics = true;
  static const bool enablePushNotifications = true;
  static const bool enableDarkMode = true;
  
  // Limits
  static const int maxCartItems = 100;
  static const int maxWishlistItems = 200;
  static const int productsPerPage = 20;
  
  // Free shipping threshold
  static const double freeShippingThreshold = 499.0;
  
  // Reward points
  static const int pointsPerRupee = 10;
  static const int minPointsToRedeem = 100;
  
  // Order status
  static const String orderStatusPending = 'pending';
  static const String orderStatusProcessing = 'processing';
  static const String orderStatusShipped = 'shipped';
  static const String orderStatusDelivered = 'delivered';
  static const String orderStatusCancelled = 'cancelled';
  
  // Payment methods
  static const String paymentUPI = 'upi';
  static const String paymentCard = 'card';
  static const String paymentNetBanking = 'net_banking';
  static const String paymentCOD = 'cod';
  
  // Delivery options
  static const String deliveryStandard = 'standard';
  static const String deliveryExpress = 'express';
  static const String deliverySameDay = 'same_day';
}