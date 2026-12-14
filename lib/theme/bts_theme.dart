import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BtsColors {
  static const purple = Color(0xFF7C4DDB);
  static const lavender = Color(0xFFB79CFF);
  static const lightBackground = Color(0xFFF6F2FF);
  static const darkBackground = Color(0xFF120B1F);
  static const darkSurface = Color(0xFF1D1330);
}

ThemeData btsTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final bg = dark ? BtsColors.darkBackground : BtsColors.lightBackground;
  final surface = dark ? BtsColors.darkSurface : Colors.white;

  final scheme = ColorScheme.fromSeed(
    seedColor: BtsColors.purple,
    brightness: brightness,
  ).copyWith(
    primary: dark ? BtsColors.lavender : BtsColors.purple,
    secondary: BtsColors.lavender,
    surface: bg,
  );

  final textTheme = GoogleFonts.nunitoTextTheme(
    ThemeData(brightness: brightness).textTheme,
  ).apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: bg,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: bg,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.primary.withValues(alpha: 0.25)),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: scheme.primary.withValues(alpha: 0.2),
      thickness: 1,
    ),
  );
}