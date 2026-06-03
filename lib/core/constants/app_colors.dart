import 'package:flutter/material.dart';

/// [AppColors] defines the color palette for the entire application.
/// Following a centralized color management approach ensures consistency 
/// and makes it easier to implement dark mode in the future.
class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF9C27B0);
  static const Color primaryLight = Color(0xFFD05CE3);
  static const Color primaryDark = Color(0xFF6A0080);

  static const Color secondary = Color(0xFFE91E63);
  static const Color secondaryLight = Color(0xFFFF6090);
  static const Color secondaryDark = Color(0xFFB0003A);

  // Background Colors
  static const Color background = Color(0xFFF7F4FA);
  static const Color surface = Colors.white;

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // Neutral Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFBDBDBD);

  // Private constructor to prevent instantiation
  AppColors._();
}
