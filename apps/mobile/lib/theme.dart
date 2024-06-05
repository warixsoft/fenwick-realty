import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const navy = Color(0xFF1C2A4A);
const stone = Color(0xFFF4F1EA);
const brass = Color(0xFFB08D57);
const ink = Color(0xFF1A1E28);

ThemeData fenwickTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: navy,
      secondary: brass,
      surface: stone,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: ink,
    ),
    scaffoldBackgroundColor: stone,
  );
  return base.copyWith(
    textTheme: GoogleFonts.karlaTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(backgroundColor: stone, foregroundColor: navy, elevation: 0),
  );
}
