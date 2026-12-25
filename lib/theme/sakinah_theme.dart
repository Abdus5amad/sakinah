import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SakinahColors {
  // Light — Warm Parchment & Forest Emerald
  static const Color lightCanvas = Color(0xFFF6F2E9);
  static const Color lightSurface = Color(0xFFFFFDF8);
  static const Color lightSurfaceMuted = Color(0xFFEEE8DC);
  static const Color lightBorder = Color(0xFFE0D7C6);
  static const Color lightInk = Color(0xFF1B221F);
  static const Color lightInkMuted = Color(0xFF5D655F);
  static const Color lightPrimary = Color(0xFF16423C);
  static const Color lightPrimarySoft = Color(0xFFE4ECE9);
  static const Color lightGold = Color(0xFF9F7434);

  // Dark — Deep Green-Black & Warm Champagne Gold
  static const Color darkCanvas = Color(0xFF0B1513);
  static const Color darkSurface = Color(0xFF13231F);
  static const Color darkSurfaceMuted = Color(0xFF1A2E29);
  static const Color darkBorder = Color(0xFF243A34);
  static const Color darkInk = Color(0xFFF1ECE1);
  static const Color darkInkMuted = Color(0xFFA0ABA5);
  static const Color darkPrimary = Color(0xFFD5B16E);
  static const Color darkPrimarySoft = Color(0xFF213631);
  static const Color darkGold = Color(0xFFD5B16E);

  // Liquid Glass Navigation Surface Tokens
  static const Color lightGlassFill = Color(0xE8FFFDF8);
  static const Color lightGlassBorder = Color(0x99E0D7C6);
  static const Color darkGlassFill = Color(0xDF13231F);
  static const Color darkGlassBorder = Color(0x55D5B16E);
}

class SakinahPalette extends ThemeExtension<SakinahPalette> {
  final Color canvas;
  final Color surface;
  final Color surfaceMuted;
  final Color border;
  final Color ink;
  final Color inkMuted;
  final Color primary;
  final Color primarySoft;
  final Color gold;
  final Color glassFill;
  final Color glassBorder;

  const SakinahPalette({
    required this.canvas,
    required this.surface,
    required this.surfaceMuted,
    required this.border,
    required this.ink,
    required this.inkMuted,
    required this.primary,
    required this.primarySoft,
    required this.gold,
    required this.glassFill,
    required this.glassBorder,
  });

  static const light = SakinahPalette(
    canvas: SakinahColors.lightCanvas,
    surface: SakinahColors.lightSurface,
    surfaceMuted: SakinahColors.lightSurfaceMuted,
    border: SakinahColors.lightBorder,
    ink: SakinahColors.lightInk,
    inkMuted: SakinahColors.lightInkMuted,
    primary: SakinahColors.lightPrimary,
    primarySoft: SakinahColors.lightPrimarySoft,
    gold: SakinahColors.lightGold,
    glassFill: SakinahColors.lightGlassFill,
    glassBorder: SakinahColors.lightGlassBorder,
  );

  static const dark = SakinahPalette(
    canvas: SakinahColors.darkCanvas,
    surface: SakinahColors.darkSurface,
    surfaceMuted: SakinahColors.darkSurfaceMuted,
    border: SakinahColors.darkBorder,
    ink: SakinahColors.darkInk,
    inkMuted: SakinahColors.darkInkMuted,
    primary: SakinahColors.darkPrimary,
    primarySoft: SakinahColors.darkPrimarySoft,
    gold: SakinahColors.darkGold,
    glassFill: SakinahColors.darkGlassFill,
    glassBorder: SakinahColors.darkGlassBorder,
  );

  @override
  SakinahPalette copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceMuted,
    Color? border,
    Color? ink,
    Color? inkMuted,
    Color? primary,
    Color? primarySoft,
    Color? gold,
    Color? glassFill,
    Color? glassBorder,
  }) {
    return SakinahPalette(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      border: border ?? this.border,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      gold: gold ?? this.gold,
      glassFill: glassFill ?? this.glassFill,
      glassBorder: glassBorder ?? this.glassBorder,
    );
  }

  @override
  SakinahPalette lerp(ThemeExtension<SakinahPalette>? other, double t) {
    if (other is! SakinahPalette) return this;
    return SakinahPalette(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
    );
  }
}

extension SakinahThemeContext on BuildContext {
  SakinahPalette get palette =>
      Theme.of(this).extension<SakinahPalette>() ?? SakinahPalette.light;
}

ThemeData buildSakinahTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final p = isDark ? SakinahPalette.dark : SakinahPalette.light;

  final baseText = GoogleFonts.plusJakartaSansTextTheme(
    isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
  ).apply(
    bodyColor: p.ink,
    displayColor: p.ink,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    scaffoldBackgroundColor: p.canvas,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: p.primary,
      onPrimary: isDark ? SakinahColors.darkCanvas : Colors.white,
      secondary: p.gold,
      onSecondary: isDark ? SakinahColors.darkCanvas : Colors.white,
      error: const Color(0xFFB33A3A),
      onError: Colors.white,
      surface: p.surface,
      onSurface: p.ink,
    ),
    textTheme: baseText.copyWith(
      displaySmall: GoogleFonts.cormorantGaramond(
        fontSize: 34,
        fontWeight: FontWeight.w600,
        color: p.ink,
        height: 1.15,
      ),
      headlineMedium: GoogleFonts.cormorantGaramond(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color: p.ink,
        height: 1.2,
      ),
      titleLarge: GoogleFonts.cormorantGaramond(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: p.ink,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 15,
        color: p.ink,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        fontSize: 14.5,
        height: 1.55,
        color: p.ink,
      ),
      bodySmall: baseText.bodySmall?.copyWith(
        fontSize: 12.5,
        color: p.inkMuted,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: p.canvas,
      foregroundColor: p.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.cormorantGaramond(
        fontSize: 25,
        fontWeight: FontWeight.w600,
        color: p.ink,
      ),
    ),
    dividerColor: p.border,
    extensions: [p],
  );
}

TextStyle arabicTextStyle({
  required double fontSize,
  required Color color,
  FontWeight fontWeight = FontWeight.w500,
  double height = 2.0,
}) {
  return GoogleFonts.amiri(
    fontSize: fontSize,
    color: color,
    fontWeight: fontWeight,
    height: height,
  );
}
