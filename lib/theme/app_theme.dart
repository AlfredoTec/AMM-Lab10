import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ─── Colores Prime Video ───────────────────────────────────────────────────
  static const Color background = Color(0xFF0F171E);
  static const Color surface = Color(0xFF1A242F);
  static const Color surfaceVariant = Color(0xFF243040);
  static const Color primaryBlue = Color(0xFF00A8E1);
  static const Color accentOrange = Color(0xFFFF9900);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8899A8);
  static const Color textMuted = Color(0xFF556677);
  static const Color cardOverlay = Color(0xCC0F171E);
  static const Color primeGold = Color(0xFFFFD700);

  // ─── Fuentes ──────────────────────────────────────────────────────────────
  // 1. Montserrat → títulos, encabezados
  // 2. Lato       → cuerpo de texto, descripciones
  // 3. Oswald     → metadatos, badges, etiquetas

  static TextStyle montserrat(
    double size, {
    FontWeight weight = FontWeight.w600,
    Color color = textPrimary,
    double? height,
    double letterSpacing = 0,
  }) =>
      GoogleFonts.montserrat(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle lato(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color color = textPrimary,
    double? height,
  }) =>
      GoogleFonts.lato(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );

  static TextStyle oswald(
    double size, {
    FontWeight weight = FontWeight.w500,
    Color color = textSecondary,
  }) =>
      GoogleFonts.oswald(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: 0.8,
      );

  // ─── Tema Global ──────────────────────────────────────────────────────────
  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: primaryBlue,
          secondary: accentOrange,
          surface: surface,
          onPrimary: textPrimary,
          onSecondary: background,
          onSurface: textPrimary,
        ),
        // TextTheme con las 3 familias
        textTheme: TextTheme(
          displayLarge: montserrat(32, weight: FontWeight.w800),
          displayMedium: montserrat(28, weight: FontWeight.w700),
          displaySmall: montserrat(24, weight: FontWeight.w700),
          headlineLarge: montserrat(22, weight: FontWeight.w700),
          headlineMedium: montserrat(18, weight: FontWeight.w600),
          headlineSmall: montserrat(16, weight: FontWeight.w600),
          titleLarge: lato(16, weight: FontWeight.w700),
          titleMedium: lato(14, weight: FontWeight.w600),
          titleSmall: lato(13, weight: FontWeight.w500),
          bodyLarge: lato(15, height: 1.6),
          bodyMedium: lato(13, color: textSecondary, height: 1.5),
          bodySmall: oswald(12),
          labelLarge: oswald(13, weight: FontWeight.w600, color: textPrimary),
          labelMedium: oswald(11),
          labelSmall: oswald(10),
        ),
        // AppBar
        appBarTheme: AppBarTheme(
          backgroundColor: background,
          elevation: 0,
          scrolledUnderElevation: 4,
          shadowColor: Colors.black54,
          centerTitle: false,
          titleTextStyle: montserrat(18, weight: FontWeight.w700, color: primaryBlue),
          iconTheme: const IconThemeData(color: textPrimary, size: 24),
        ),
        // Card
        cardTheme: CardThemeData(
          color: surface,
          elevation: 4,
          shadowColor: Colors.black45,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          clipBehavior: Clip.antiAlias,
        ),
        // BottomNavigationBar
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: surface,
          selectedItemColor: primaryBlue,
          unselectedItemColor: textMuted,
          selectedLabelStyle: oswald(10, color: primaryBlue),
          unselectedLabelStyle: oswald(10),
          type: BottomNavigationBarType.fixed,
        ),
        // ElevatedButton
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlue,
            foregroundColor: textPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: montserrat(14, weight: FontWeight.w700),
          ),
        ),
        // OutlinedButton
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: textPrimary,
            side: const BorderSide(color: textSecondary),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: montserrat(14, weight: FontWeight.w600),
          ),
        ),
        // Divider
        dividerTheme: const DividerThemeData(color: surfaceVariant, thickness: 1),
        // ListTile
        listTileTheme: ListTileThemeData(
          tileColor: Colors.transparent,
          iconColor: textSecondary,
          textColor: textPrimary,
          subtitleTextStyle: lato(12, color: textMuted),
        ),
        // Chips
        chipTheme: ChipThemeData(
          backgroundColor: surfaceVariant,
          labelStyle: oswald(11, color: textPrimary),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      );
}
