import 'package:flutter/material.dart';

extension ColorExtensions on Color {
  /// Returns a lighter version of this color by increasing lightness.
  Color lighten([double amount = 0.2]) {
    final hsl = HSLColor.fromColor(this);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }

  /// Returns a darker version of this color by decreasing lightness.
  Color darken([double amount = 0.2]) {
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  /// Converts this color into a MaterialColor by generating all shades.
  MaterialColor get toMaterialColor {
    return MaterialColor(toARGB32(), {
      50: lighten(0.45),
      100: lighten(0.35),
      200: lighten(0.25),
      300: lighten(0.15),
      400: lighten(0.07),
      500: this,
      600: darken(0.05),
      700: darken(0.10),
      800: darken(0.15),
      900: darken(0.20),
    });
  }

  int get _r255 => (r * 255).round() & 0xFF;
  int get _g255 => (g * 255).round() & 0xFF;
  int get _b255 => (b * 255).round() & 0xFF;
  int get _a255 => (a * 255).round() & 0xFF;

  /// #RRGGBB
  String get toHex6 {
    return '#'
        '${_r255.toRadixString(16).padLeft(2, '0')}'
        '${_g255.toRadixString(16).padLeft(2, '0')}'
        '${_b255.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }

  /// #AARRGGBB
  String get toHex8 {
    return '#'
        '${_a255.toRadixString(16).padLeft(2, '0')}'
        '${_r255.toRadixString(16).padLeft(2, '0')}'
        '${_g255.toRadixString(16).padLeft(2, '0')}'
        '${_b255.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }

  Color op(num opacity) => withValues(alpha: opacity.toDouble());
  Color alp(int alpha) => withAlpha(alpha);
}

extension ColorCodeStringExtension on String? {
  /// Converts a hex color string or color code to [Color].
  Color? toColor([Color? fallback]) => fromColorCode() ?? fallback;

  /// Converts a color code string to [Color].
  Color? fromColorCode() {
    final str = this?.trim();
    if (str == null || str.isEmpty) return null;

    try {
      if (str.startsWith('rgb(') || str.startsWith('rgba(')) {
        final match = RegExp(
          r'rgba?\s*\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*([\d.]+)\s*)?\)',
        ).firstMatch(str);
        if (match != null) {
          final r = int.tryParse(match.group(1) ?? '') ?? 0;
          final g = int.tryParse(match.group(2) ?? '') ?? 0;
          final b = int.tryParse(match.group(3) ?? '') ?? 0;
          final aStr = match.group(4);
          final a = aStr != null
              ? ((double.tryParse(aStr) ?? 1.0) * 255).round().clamp(0, 255)
              : 255;
          return Color.fromARGB(a, r, g, b);
        }
      }

      String hex = str;
      if (hex.startsWith('0x') || hex.startsWith('0X')) {
        hex = hex.substring(2);
      } else if (hex.startsWith('#')) {
        hex = hex.substring(1);
      }

      if (hex.length == 3) {
        hex = hex.split('').map((c) => '$c$c').join();
      }

      if (hex.length == 6) {
        hex = 'FF$hex';
      }

      if (hex.length == 8) {
        final val = int.tryParse(hex, radix: 16);
        if (val != null) {
          return Color(val);
        }
      }
    } catch (_) {}
    return null;
  }

  /// Converts a hex color string to [Color] with a fallback default color.
  Color toColorWithFallback([Color defaultColor = const Color(0xFF035865)]) {
    return toColor() ?? defaultColor;
  }
}

extension ColorCodeObjectExtension on Object? {
  Color? toColor([Color? fallback]) {
    if (this == null) return fallback;
    if (this is Color) return this as Color;
    if (this is int) return Color(this as int);
    return toString().toColor(fallback);
  }
}

extension ColorCodeNumExtension on num? {
  Color? toColor([Color? fallback]) => this != null ? Color(this!.toInt()) : fallback;
}
