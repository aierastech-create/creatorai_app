import 'package:flutter/material.dart';

class AppTheme {
  // 🎨 Colors (from your Tailwind config)
  static const Color primary = Color(0xFFB6A0FF);
  static const Color primaryDim = Color(0xFF7E51FF);
  static const Color secondary = Color(0xFF00AFFE);
  static const Color tertiary = Color(0xFFFF6C95);

  static const Color background = Color(0xFF0D0D18);
  static const Color surface = Color(0xFF12121E);
  static const Color surfaceContainer = Color(0xFF181826);
  static const Color surfaceHigh = Color(0xFF1E1E2D);
  static const Color surfaceHighest = Color(0xFF242434);

  // Container / tinted surfaces
  static const Color primaryContainer = Color(0xFF252040);
  static const Color secondaryContainer = Color(0xFF1A2A30);
  static const Color tertiaryContainer = Color(0xFF2A1520);

  static const Color textPrimary = Color(0xFFE9E6F7);
  static const Color textSecondary = Color(0xFFABA9B9);
  static const Color outline = Color(0xFF757482);
  static const Color outlineVariant = Color(0xFF474754);

  static const Color error = Color(0xFFFF6E84);

  // 🌙 Dark Theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,

    // Color Scheme
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: secondary,
      surface: surface,
      error: error,
      onPrimary: Color(0xFF340090),
      onSecondary: Color(0xFF002A42),
      onSurface: textPrimary,
    ),

    // 📝 Typography
    fontFamily: 'Inter',

    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 40,
        fontWeight: FontWeight.w800,
        color: textPrimary,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: textPrimary,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: textPrimary),
      bodyMedium: TextStyle(fontSize: 14, color: textSecondary),
      labelSmall: TextStyle(
        fontSize: 10,
        letterSpacing: 1.2,
        fontWeight: FontWeight.w500,
        color: textSecondary,
      ),
    ),

    // 📦 AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: textPrimary,
      ),
    ),

    // 🧱 Card Theme (Bento Grid)
    cardTheme: CardThemeData(
      color: surfaceHighest,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      shadowColor: primary.withOpacity(0.1),
    ),

    // 🔘 Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),

    // 🔳 Bottom Navigation
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
    ),

    // 🧾 Divider / Outline
    dividerColor: outline,

    // ✨ Icon Theme
    iconTheme: const IconThemeData(color: textPrimary),
  );
}
