// lib/core/utils/helpers/date_helper.dart
import 'package:intl/intl.dart';

class DateHelper {
  static const String formatDefault = 'dd MMM yyyy';
  static const String formatDateTime = 'dd MMM yyyy HH:mm';
  static const String formatTime = 'HH:mm';
  static const String formatDay = 'EEEE';
  static const String formatMonth = 'MMMM';
  static const String formatYear = 'yyyy';
  
  // Format date
  static String format(DateTime date, {String format = formatDefault}) {
    return DateFormat(format).format(date);
  }
  
  // Format relative time
  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} years ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 7) {
      return '${(difference.inDays / 7).floor()} weeks ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }
  
  // Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }
  
  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year && date.month == yesterday.month && date.day == yesterday.day;
  }
  
  // Check if date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.year == tomorrow.year && date.month == tomorrow.month && date.day == tomorrow.day;
  }
  
  // Get delivery date
  static DateTime getDeliveryDate(int businessDays) {
    DateTime date = DateTime.now();
    int daysAdded = 0;
    
    while (daysAdded < businessDays) {
      date = date.add(const Duration(days: 1));
      // Skip weekends
      if (date.weekday != DateTime.saturday && date.weekday != DateTime.sunday) {
        daysAdded++;
      }
    }
    return date;
  }
  
  // Get age from date of birth
  static int getAge(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month || (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age;
  }
  
  // Get start of day
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  // Get end of day
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }
  
  // Parse string to date
  static DateTime? parseDate(String dateString, {String format = formatDefault}) {
    try {
      return DateFormat(format).parse(dateString);
    } catch (e) {
      return null;
    }
  }
  
  // Get days between dates
  static int daysBetween(DateTime from, DateTime to) {
    return to.difference(from).inDays.abs();
  }
}