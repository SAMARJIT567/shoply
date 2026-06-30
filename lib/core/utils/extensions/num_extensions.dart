// lib/core/utils/extensions/num_extensions.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension NumExtensions on num {
  // Format as currency
  String toCurrency({String symbol = '₹', int decimalDigits = 0}) {
    final formatter = NumberFormat.currency(
      symbol: symbol,
      decimalDigits: decimalDigits,
    );
    return formatter.format(this);
  }
  
  // Format as percentage
  String toPercentage({int decimalDigits = 0}) {
    return '${toStringAsFixed(decimalDigits)}%';
  }
  
  // Check if within range
  bool isBetween(num min, num max) {
    return this >= min && this <= max;
  }
  
  // Format with suffix (K, M, B)
  String toCompactString() {
    return NumberFormat.compact().format(this);
  }
  
  // Format as ordinal (1st, 2nd, 3rd, etc.)
  String toOrdinal() {
    final intValue = toInt();
    if (intValue % 100 >= 11 && intValue % 100 <= 13) {
      return '${intValue}th';
    }
    switch (intValue % 10) {
      case 1:
        return '${intValue}st';
      case 2:
        return '${intValue}nd';
      case 3:
        return '${intValue}rd';
      default:
        return '${intValue}th';
    }
  }
  
  // Get time ago (for numbers representing seconds)
  String toTimeAgo() {
    final seconds = toInt();
    if (seconds < 60) return '${seconds}s';
    final minutes = seconds ~/ 60;
    if (minutes < 60) return '${minutes}m';
    final hours = minutes ~/ 60;
    if (hours < 24) return '${hours}h';
    final days = hours ~/ 24;
    if (days < 7) return '${days}d';
    final weeks = days ~/ 7;
    if (weeks < 4) return '${weeks}w';
    final months = weeks ~/ 4;
    if (months < 12) return '${months}mo';
    final years = months ~/ 12;
    return '${years}y';
  }

  // Sizedbox shortcuts
  Widget get heightBox => SizedBox(height: toDouble());
  Widget get widthBox => SizedBox(width: toDouble());
}
