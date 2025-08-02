import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ColorScheme scheme(Brightness b) => ColorScheme.fromSeed(
        seedColor: const Color(0xFF3B99FC),
        brightness: b,
      );

  static ThemeData light() => ThemeData(
        colorScheme: scheme(Brightness.light),
        textTheme: GoogleFonts.interTextTheme(),
        useMaterial3: true,
      );

  static ThemeData dark() => ThemeData(
        colorScheme: scheme(Brightness.dark),
        textTheme: GoogleFonts.interTextTheme().apply(bodyColor: Colors.white),
        useMaterial3: true,
      );
}
