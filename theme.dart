import 'package:flutter/material.dart';

class AppTheme {
  static const bgDark    = Color(0xFF060f1e);
  static const bgMid     = Color(0xFF0b1e3d);
  static const bgCard    = Color(0xFF0f2a5a);
  static const border    = Color(0xFF1a3358);
  static const accent    = Color(0xFFf59e0b);
  static const textMain  = Color(0xFFf8fafc);
  static const textSub   = Color(0xFF94a3b8);
  static const textMuted = Color(0xFF475569);

  static const srcColors = {
    'SPC': Color(0xFF8b5cf6),
    'MM':  Color(0xFFef4444),
    'EM':  Color(0xFFf59e0b),
    'IM':  Color(0xFF3b82f6),
    'OM':  Color(0xFF10b981),
  };

  static const srcIcons = {
    'SPC': '📦', 'MM': '🛠️', 'EM': '⚡', 'IM': '🔧', 'OM': '📖',
  };

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: bgDark,
    colorScheme: ColorScheme.dark(
      primary: accent,
      surface: bgMid,
      onSurface: textMain,
    ),
    fontFamily: 'Roboto',
    appBarTheme: const AppBarTheme(
      backgroundColor: bgMid,
      foregroundColor: textMain,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: bgDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: accent, width: 1.5),
      ),
      hintStyle: const TextStyle(color: textMuted),
      prefixIconColor: textMuted,
    ),
  );
}
