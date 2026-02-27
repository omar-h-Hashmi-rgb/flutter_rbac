import 'package:flutter/material.dart';
import 'app_spacing.dart';

/// Defines the global theme for the application, ensuring high visual polish.
class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2563EB), // A modern professional blue
      brightness: Brightness.light,
      surface: const Color(0xFFF8FAFC),
      background: const Color(0xFFF1F5F9), // Subtle light gray for scaffold background
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.background,
      
      // Global CardTheme enforces consistent elevation, margins, and rounded corners
      // so we don't need to specify these in every individual card.
      cardTheme: CardThemeData(
        elevation: 2,
        margin: const EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: AppSpacing.lg,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: Colors.white,
        surfaceTintColor: Colors.transparent, // Prevents Material 3 tinting over white cards
      ),
      
      // Define polished typography
      textTheme: const TextTheme(
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.15,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Colors.black87,
        ),
      ),
      
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
      ),
    );
  }
}
