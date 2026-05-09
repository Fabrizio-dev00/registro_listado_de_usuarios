import 'package:flutter/material.dart';

class AppTheme {
  static const kPink    = Color(0xFFFF2D6F);
  static const kBg      = Color(0xFF1A1A2E);
  static const kSurface = Color(0xFF252540);
  static const kSurface2= Color(0xFF2E2E50);
  static const kMuted   = Color(0xFF9999BB);

  static final ThemeData theme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: kBg,
    colorScheme: const ColorScheme.dark(
      primary: kPink,
      secondary: kPink,
      surface: kSurface,
    ),
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF444466)),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: kPink),
      ),
      labelStyle: const TextStyle(color: kMuted),
      hintStyle: const TextStyle(color: Color(0xFF666688)),
      suffixIconColor: kMuted,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPink,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(vertical: 14),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 1),
      ),
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Color(0xFFCCCCEE)),
      bodyLarge: TextStyle(color: Colors.white),
    ),
    fontFamily: 'Roboto',
  );
}