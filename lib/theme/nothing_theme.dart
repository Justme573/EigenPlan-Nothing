import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NothingColors {
  static const red = Color(0xFFD71921);
  static const black = Color(0xFF000000);
  static const white = Color(0xFFFFFFFF);
  static const lightBackground = Color(0xFFF2F2F2);
  static const darkSurface = Color(0xFF121212);
}

ThemeData nothingTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final bg = dark ? NothingColors.black : NothingColors.lightBackground;
  final fg = dark ? NothingColors.white : NothingColors.black;
  final surface = dark ? NothingColors.darkSurface : NothingColors.white;

  final scheme = ColorScheme(
    brightness: brightness,
    primary: fg,
    onPrimary: bg,
    secondary: NothingColors.red,
    onSecondary: NothingColors.white,
    error: NothingColors.red,
    onError: NothingColors.white,
    surface: bg,
    onSurface: fg,
  );

  // Basis: Mono-Schrift für alles, Punktmatrix für große Titel
  final base = GoogleFonts.spaceMonoTextTheme(
    ThemeData(brightness: brightness).textTheme,
  ).apply(bodyColor: fg, displayColor: fg);

  final textTheme = base.copyWith(
    displayLarge: GoogleFonts.doto(textStyle: base.displayLarge),
    displayMedium: GoogleFonts.doto(textStyle: base.displayMedium),
    displaySmall: GoogleFonts.doto(textStyle: base.displaySmall),
    headlineLarge: GoogleFonts.doto(textStyle: base.headlineLarge),
    headlineMedium: GoogleFonts.doto(textStyle: base.headlineMedium),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: bg,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: bg,
      foregroundColor: fg,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.doto(
        textStyle: base.titleLarge,
        fontWeight: FontWeight.bold,
      ),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: fg.withValues(alpha: 0.15)),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: fg.withValues(alpha: 0.15),
      thickness: 1,
    ),
  );
}