import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primaryPurple = Color(0xFF6B46C1);
  static const Color primaryPurpleDark = Color(0xFF553C9A);
  static const Color primaryPurpleLight = Color(0xFF9F7AEA);

  // Background colors
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color lightPurple = Color(0xFFF3F4F6);

  // Text colors
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);

  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Category colors for reports
  static const Color categoryBache = Color(0xFFEF4444); // Red
  static const Color categoryCarretera = Color(0xFF3B82F6); // Blue
  static const Color categoryReten = Color(0xFFF59E0B); // Orange
  static const Color categoryAccidente = Color(0xFFDC2626); // Dark Red
  static const Color categoryBasura = Color(0xFF10B981); // Green
  static const Color categoryOtro = Color(0xFF6B7280); // Gray

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryPurple, primaryPurpleDark],
  );
}
