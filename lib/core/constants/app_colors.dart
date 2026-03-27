import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0D47A1);
  static const Color primaryLight = Color(0xFF1976D2);
  static const Color accent = Color(0xFF42A5F5);
  static const Color background = Color(0xFFF5F7FA);
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color error = Color(0xFFE53935);
  static const Color cardBackground = Colors.white;

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0D47A1), Color(0xFF1565C0), Color(0xFF1976D2)],
  );

  static const Map<String, Color> categoryColors = {
    'general': Color(0xFF1976D2),
    'technology': Color(0xFF7B1FA2),
    'business': Color(0xFF00796B),
    'sports': Color(0xFFE64A19),
    'health': Color(0xFFC62828),
    'science': Color(0xFF2E7D32),
    'entertainment': Color(0xFFAD1457),
  };
}
