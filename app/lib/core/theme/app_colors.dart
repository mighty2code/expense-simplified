import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_theme.dart';

class AppColors {
  // Common Colors
  static const black = Color(0xFF000000);
  static const white = Color(0xFFFFFFFF);
  static const transparent = Color(0x00000000);

  // Financial Semantics
  static const expense = Color(0xFFEF4444); // Red/Debit
  static const income = Color(0xFF10B981); // Emerald/Credit
  static const red = Color(0xFFEF4444);
  static const redDark = Color(0xFFB91C1C);
  static const green = Color(0xFF10B981);
  static const cyan = Color(0xFF06B6D4);
  static const orange = Color(0xFFF59E0B);

  // Brand Palette (Modern Emerald & Indigo)
  static const primary = Color(0xFF059669); // Deep Emerald
  static const primaryLight = Color(0xFF10B981); // Mint Emerald
  static const secondary = Color(0xFF4F46E5); // Indigo Accent
  static const secondaryDark = Color(0xFF3730A3);

  // Backgrounds & Surfaces (Light)
  static const lightBackground = Color(0xFFF8FAFC); // Clean Slate-50
  static const lightSurface = Color(0xFFFFFFFF); // Card surface
  static const lightestSurface = Color(0xFFF1F5F9); // Input/Subtle card
  static const lightBorder = Color(0xFFE2E8F0);

  // Backgrounds & Surfaces (Dark)
  static const darkBackground = Color(0xFF090D16); // Deep Obsidian
  static const darkSurface = Color(0xFF111827); // Dark Slate Card
  static const darkBorder = Color(0xFF1F2937);

  // Neutrals
  static const grey = Color(0xFF64748B);
  static const lightGrey = Color(0xFF94A3B8);
  static const lightestGrey = Color(0xFFE2E8F0);

  static Color highContrast(BuildContext context) =>
      AppThemes.isDarkTheme(context) ? white : black;

  // Gradients
  static const selectionGradient = [
    Color(0x66111827),
    Color(0xFF059669),
    Color(0x66090D16),
  ];

  static const selectionGradientLight = [
    Color(0xFFE6F4EA),
    Color(0xFF10B981),
    Color(0xFFFFFFFF),
  ];

  static const buttonGradient = [
    Color(0xFF10B981),
    Color(0xFF059669),
  ];

  static const lineGreen = [Color(0x10059669), Color(0xFF10B981)];
  static const lineBlue = [Color(0x103B82F6), Color(0xFF3B82F6)];
  static const linePurple = [Color(0x108B5CF6), Color(0xFF8B5CF6)];

  static final primarySwatch = getMaterialColor(primary);

  static MaterialColor getMaterialColor(Color color) {
    final List<double> strengths = <double>[.05];
    final Map<int, Color> swatch = {};
    final int r = (color.r * 255).round(),
        g = (color.g * 255).round(),
        b = (color.b * 255).round();

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (var strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.toARGB32(), swatch);
  }
}
