import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SparTheme {
  static const Color green = Color(0xFF00552C);
  static const Color greenDark = Color(0xFF003D1F);
  static const Color red = Color(0xFFBC000C);
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color.fromARGB(255, 20, 65, 36);
  static const Color textDark = Color(0xFF1C1B1B);
  static const Color textGrey = Color(0xFF6F7A6F);
  static const Color border = Color(0xFFBECABD);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: green,
        secondary: red,
        surface: background,
        onPrimary: white,
        onSecondary: white,
        onSurface: textDark,
      ),
      textTheme: GoogleFonts.manropeTextTheme(),
      scaffoldBackgroundColor: const Color(0xFFEFF7F2),
      appBarTheme: AppBarTheme(
        backgroundColor: white,
        foregroundColor: textDark,
        elevation: 0,
        titleTextStyle: GoogleFonts.manrope(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: green,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: green,
        unselectedItemColor: textGrey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}