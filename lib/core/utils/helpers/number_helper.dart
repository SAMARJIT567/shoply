// lib/core/utils/helpers/number_helper.dart
import 'package:intl/intl.dart';

class NumberHelper {
  // Format as currency
  static String toCurrency(double amount, {String symbol = '₹', int decimalDigits = 0}) {
    final formatter = NumberFormat.currency(
      symbol: symbol,
      decimalDigits: decimalDigits,
    );
    return formatter.format(amount);
  }
  
  // Format with suffix (K, M, B)
  static String toCompact(double number) {
    if (number >= 1000000000) {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    }
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    }
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toStringAsFixed(0);
  }
  
  // Format as percentage
  static String toPercentage(double number, {int decimalDigits = 0}) {
    return '${number.toStringAsFixed(decimalDigits)}%';
  }
  
  // Calculate discount percentage
  static double calculateDiscount(double originalPrice, double discountedPrice) {
    if (originalPrice <= 0) return 0;
    return ((originalPrice - discountedPrice) / originalPrice) * 100;
  }
  
  // Clamp number between min and max
  static double clamp(double value, double min, double max) {
    return value.clamp(min, max);
  }
  
  // Convert to ordinal
  static String toOrdinal(int number) {
    if (number % 100 >= 11 && number % 100 <= 13) {
      return '${number}th';
    }
    switch (number % 10) {
      case 1:
        return '${number}st';
      case 2:
        return '${number}nd';
      case 3:
        return '${number}rd';
      default:
        return '${number}th';
    }
  }
  
  // Get random number between min and max
  static int randomBetween(int min, int max) {
    return min + DateTime.now().millisecondsSinceEpoch % (max - min + 1);
  }
  
  // Round to nearest multiple
  static double roundToNearest(double value, double multiple) {
    return (value / multiple).round() * multiple;
  }
  
  // Get digit count
  static int digitCount(int number) {
    return number.abs().toString().length;
  }
  
  // Sum of digits
  static int sumOfDigits(int number) {
    return number.abs().toString().split('').map(int.parse).reduce((a, b) => a + b);
  }
}