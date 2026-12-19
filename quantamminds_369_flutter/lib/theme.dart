// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// QuorumKey palette — see mockups/palette-a-quorumkey.html.
class Qk {
  static const bg = Color(0xFF080D18);
  static const surface = Color(0xFF101827);
  static const card = Color(0xFF172235);
  static const cardHover = Color(0xFF1D2A44);
  static const border = Color(0xFF24314D);
  static const teal = Color(0xFF45D6C5);
  static const blue = Color(0xFF6D8DFF);
  static const emerald = Color(0xFF32C98B);
  static const amber = Color(0xFFB9883F);
  static const amberBright = Color(0xFFF5B84B);
  static const red = Color(0xFFF16D78);
  static const text = Color(0xFFE9EEF7);
  static const textMuted = Color(0xFF8A94A8);
  static const textFaint = Color(0xFF5B6578);
}

ThemeData buildQkTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  final textTheme = GoogleFonts.interTextTheme(base.textTheme).apply(
    bodyColor: Qk.text,
    displayColor: Qk.text,
  );

  return base.copyWith(
    scaffoldBackgroundColor: Qk.bg,
    colorScheme: const ColorScheme.dark(
      primary: Qk.teal,
      onPrimary: Color(0xFF06231F),
      secondary: Qk.blue,
      onSecondary: Colors.white,
      surface: Qk.surface,
      onSurface: Qk.text,
      error: Qk.red,
      onError: Colors.white,
      outline: Qk.border,
    ),
    textTheme: textTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: Qk.bg,
      foregroundColor: Qk.text,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: Qk.card,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Qk.border),
      ),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Qk.surface,
      hintStyle: const TextStyle(color: Qk.textFaint),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Qk.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Qk.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Qk.teal, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Qk.teal,
        foregroundColor: const Color(0xFF06231F),
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Qk.teal,
        side: const BorderSide(color: Qk.teal),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: Qk.cardHover,
      contentTextStyle: TextStyle(color: Qk.text),
      behavior: SnackBarBehavior.floating,
    ),
    dividerTheme: const DividerThemeData(color: Qk.border, thickness: 1),
  );
}

const monoStyle = TextStyle(fontFamily: 'monospace', fontSize: 12);
