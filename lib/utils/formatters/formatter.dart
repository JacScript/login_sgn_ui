import 'dart:math';
import 'package:intl/intl.dart';

class HFormatter {
  HFormatter._();

  // -- Date Formatting
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date); // Customize the date format as needed
  }

  static String formatDateWithTime(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy HH:mm:ss').format(date);
  }

  static String formatTime(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('hh:mm a').format(date);
  }

  // -- Currency Formatting
  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount); // Customize the currency locale and symbol as needed
  }

  static String formatCurrencyWithSymbol(double amount, {String locale = 'en_US', String symbol = '\$'}) {
    return NumberFormat.currency(locale: locale, symbol: symbol).format(amount);
  }

  // -- Phone Number Formatting
  static String formatPhoneNumber(String phoneNumber) {
    // Assuming a 10-digit US phone number format: (123) 456-7890
    if (phoneNumber.length == 10) {
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)}-${phoneNumber.substring(6)}';
    } else if (phoneNumber.length == 11) {
      return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(4, 7)}-${phoneNumber.substring(7)}';
    }
    return phoneNumber;
  }

  // Add more custom phone number formatting logic for different formats if needed.
  static String internationalFormatPhoneNumber(String phoneNumber) {
    // Remove any non-digit characters
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // Extract country code (assuming 1-3 digits)
    String countryCode = '';
    String remainingNumber = digitsOnly;

    if (digitsOnly.startsWith('1') && digitsOnly.length == 11) {
      countryCode = '+1';
      remainingNumber = digitsOnly.substring(1);
    } else if (digitsOnly.length == 12 && digitsOnly.startsWith('91')) {
      countryCode = '+91';
      remainingNumber = digitsOnly.substring(2);
    } else if (digitsOnly.length == 10) {
      countryCode = '+1'; // Default to US if no country code
      remainingNumber = digitsOnly;
    } else {
      return phoneNumber; // Return original if format not recognized
    }

    // Format remaining number
    if (remainingNumber.length == 10) {
      return '$countryCode (${remainingNumber.substring(0, 3)}) ${remainingNumber.substring(3, 6)}-${remainingNumber.substring(6)}';
    } else if (remainingNumber.length == 7) {
      return '$countryCode ${remainingNumber.substring(0, 3)}-${remainingNumber.substring(3)}';
    }

    return phoneNumber;
  }

  // -- Number Formatting
  static String formatNumber(int number) {
    return NumberFormat.decimalPattern().format(number);
  }

  static String formatCompactNumber(int number) {
    return NumberFormat.compact().format(number);
  }

  static String formatPercentage(double percentage) {
    return NumberFormat.percentPattern().format(percentage / 100);
  }

  // -- Text Capitalization
  static String capitalizeWords(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  static String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  // -- Truncation
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // -- Order/Reference Number Formatting
  static String formatOrderNumber(int orderNumber) {
    return '#ORD-${orderNumber.toString().padLeft(8, '0')}';
  }

  // -- Masking
  static String maskEmail(String email) {
    if (!email.contains('@')) return email;
    final parts = email.split('@');
    final name = parts[0];
    final domain = parts[1];

    if (name.length <= 2) return email;
    final maskedName = name[0] + '*' * (name.length - 2) + name[name.length - 1];
    return '$maskedName@$domain';
  }

  static String maskCreditCard(String cardNumber) {
    if (cardNumber.length < 4) return cardNumber;
    final last4 = cardNumber.substring(cardNumber.length - 4);
    return '**** **** **** $last4';
  }

  // -- File Size Formatting
  static String formatFileSize(int bytes) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    var i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(1)} ${suffixes[i]}';
  }
}
