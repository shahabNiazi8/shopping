import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'Shopping App';
  
  static const Color primaryGreen = Color(0xff972FFF);
  static const Color accentPurple = Color(0xffB4F192);
  
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 14.0;
  
  static const Duration animationDuration = Duration(milliseconds: 300);
  
  static const String defaultProductImage = 'https://via.placeholder.com/400';
  
  static const int maxCartItems = 99;
  
  static const List<String> orderStatuses = [
    'Pending',
    'Processing',
    'Shipped',
    'Delivered',
    'Cancelled',
  ];
  
  static const Map<String, IconData> categoryIcons = {
    'Electronics': Icons.devices,
    'Fashion': Icons.checkroom,
    'Home': Icons.home,
    'Sports': Icons.sports_basketball,
    'Books': Icons.book,
    'Other': Icons.category,
  };
  
  static String formatCurrency(double amount) {
    return '\$${amount.toStringAsFixed(2)}';
  }
  
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'processing':
        return Colors.blue;
      case 'shipped':
        return primaryGreen;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
