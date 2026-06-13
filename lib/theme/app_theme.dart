import 'package:flutter/cupertino.dart';

class AppTheme {
  // Paleta "Azul océano"
  static const kAccent  = Color(0xFF38BDF8); // celeste
  static const kAccent2 = Color(0xFF818CF8); // azul/índigo
  static const kBgTop   = Color(0xFF0A2540); // fondo superior
  static const kBgBot   = Color(0xFF14375E); // fondo inferior
  static const kText     = Color(0xFFEAF2FB);
  static const kMuted    = Color(0xFF94A3B8);
  static const kHint     = Color(0xFF64748B);

  /// Degradado de fondo de la app.
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [kBgTop, kBgBot],
  );

  /// Degradado de acento (botones, íconos, avatares).
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kAccent, kAccent2],
  );

  /// Relleno de vidrio (glassmorphism).
  static Color glass([double o = 0.08]) => const Color(0xFFFFFFFF).withValues(alpha: o);
  static Color glassBorder([double o = 0.18]) => const Color(0xFFFFFFFF).withValues(alpha: o);

  static const CupertinoThemeData theme = CupertinoThemeData(
    brightness: Brightness.dark,
    primaryColor: kAccent,
    scaffoldBackgroundColor: kBgTop,
    barBackgroundColor: kBgTop,
    // Sin fontFamily: Cupertino usa SF Pro (la fuente de iOS) por defecto.
    textTheme: CupertinoTextThemeData(
      primaryColor: kAccent,
      textStyle: TextStyle(
        color: kText,
        fontSize: 15,
      ),
      navTitleTextStyle: TextStyle(
        inherit: false,
        color: CupertinoColors.white,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.none,
      ),
      navLargeTitleTextStyle: TextStyle(
        inherit: false,
        color: CupertinoColors.white,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        decoration: TextDecoration.none,
      ),
    ),
  );
}
