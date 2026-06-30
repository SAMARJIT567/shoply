// lib/core/utils/extensions/string_extensions.dart
extension StringExtensions on String {
  // Capitalize first letter
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
  
  // Capitalize all words
  String capitalizeAll() {
    if (isEmpty) return this;
    return split(RegExp(r'\s+')).map((word) => word.capitalize()).join(' ');
  }
  
  // Truncate with ellipsis
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
  
  // Check if valid email
  bool isValidEmail() {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }
  
  // Check if valid phone
  bool isValidPhone() {
    final phoneRegex = RegExp(r'^[0-9]{10}$');
    return phoneRegex.hasMatch(this);
  }
  
  // Check if valid pincode
  bool isValidPincode() {
    final pincodeRegex = RegExp(r'^[0-9]{6}$');
    return pincodeRegex.hasMatch(this);
  }
  
  // Get initials
  String getInitials() {
    if (isEmpty) return '';
    final names = trim().split(RegExp(r'\s+'));
    if (names.length == 1) {
      return names[0][0].toUpperCase();
    }
    return '${names[0][0]}${names[names.length - 1][0]}'.toUpperCase();
  }
  
  // Remove all whitespace
  String removeWhitespace() {
    return replaceAll(RegExp(r'\s+'), '');
  }
  
  // Check if contains only numbers
  bool isNumeric() {
    return RegExp(r'^[0-9]+$').hasMatch(this);
  }

  // Check if contains only letters and numbers
  bool isAlphanumeric() {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }
  
  // Convert to title case
  String toTitleCase() {
    if (isEmpty) return this;
    return split(RegExp(r'\s+')).map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }
  
  // Mask string (e.g., for passwords)
  String mask({int showFirst = 0, int showLast = 0, String maskChar = '*'}) {
    if (isEmpty) return this;
    if (showFirst + showLast >= length) return this;
    
    final firstPart = substring(0, showFirst);
    final lastPart = substring(length - showLast);
    final maskedPart = maskChar * (length - showFirst - showLast);
    
    return '$firstPart$maskedPart$lastPart';
  }
}
