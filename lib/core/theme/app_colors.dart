// core/theme/app_colors.dart

import 'package:flutter/material.dart';

/// App color palette
///
/// Contains all colors used throughout the app
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // ===== PRIMARY COLORS =====
  static const Color primary = Color(0xFF9DF9E1);
  static const Color primaryDark = Color(0xFF7BE6C8);
  static const Color primaryLight = Color(0xFFB3FBE8);

  // ===== TEXT COLORS =====
  static const Color textPrimary = Color(0xFF003559);
  static const Color textSecondary = Color(0xFF4A5C6A);
  static const Color textTertiary = Color(0xFF7A8A99);
  static const Color textDisabled = Color(0xFFB0B8C1);

  // ===== BACKGROUND COLORS =====
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundSecondary = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F3F5);

  // ===== STATUS COLORS =====
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // ===== ACCENT COLORS =====
  static const Color accent = Color(0xFF9DF9E1);
  static const Color accentSecondary = Color(0xFF003559);

  // ===== BORDER COLORS =====
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);

  // ===== DARK MODE COLORS (Optional) =====
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkTextPrimary = Color(0xFFE1E1E1);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);

  // ===== GRADIENT COLORS =====
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentSecondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}