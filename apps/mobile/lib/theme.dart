import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
const zinc = Color(0xFFF4F4F5);
const ink = Color(0xFF18181B);
const indigo = Color(0xFF3D4FE0);
ThemeData nookTheme() {
  final base = ThemeData(useMaterial3: true, scaffoldBackgroundColor: zinc,
    colorScheme: const ColorScheme.light(primary: indigo, surface: zinc, onPrimary: Colors.white, onSurface: ink));
  return base.copyWith(textTheme: GoogleFonts.ibmPlexSansTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: ink, elevation: 0));
}
