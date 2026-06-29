class AppConstants {
  static const String appName = 'Shoply';
  static const String appVersion = '1.0.0';

  // Storage keys
  static const String keyTheme = 'theme';
  static const String keyAuthToken = 'auth_token';
  static const String keyUser = 'user';
  static const String keyCart = 'cart';
  static const String keyWishlist = 'wishlist';
  static const String keyIsLoggedIn = 'is_logged_in';

  // Order status
  static const String orderStatusPending = 'pending';
  static const String orderStatusProcessing = 'processing';
  static const String orderStatusShipped = 'shipped';
  static const String orderStatusDelivered = 'delivered';
  static const String orderStatusCancelled = 'cancelled';
  static const String orderStatusReturned = 'returned';

  // Payment methods
  static const String paymentUPI = 'upi';
  static const String paymentCard = 'card';
  static const String paymentNetBanking = 'net_banking';
  static const String paymentCOD = 'cod';

  // Delivery types
  static const String deliveryStandard = 'standard';
  static const String deliveryExpress = 'express';
  static const String deliverySameDay = 'same_day';

  // Free shipping threshold
  static const double freeShippingThreshold = 499.0;

  // Reward points conversion
  static const int pointsPerRupee = 10;
}
