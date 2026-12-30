import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Typography scale pairing Plus Jakarta Sans (headings/scores) with DM Sans (body/UI).
abstract final class AppTypography {
  static TextTheme buildTextTheme({
    required Color onSurface,
    required Color onSurfaceMuted,
  }) {
    final display = GoogleFonts.plusJakartaSansTextTheme();
    final body = GoogleFonts.dmSansTextTheme();

    return TextTheme(
      displayLarge: display.displayLarge?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.0,
      ),
      displayMedium: display.displayMedium?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
      ),
      displaySmall: display.displaySmall?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: display.headlineLarge?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
      ),
      headlineMedium: display.headlineMedium?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: display.headlineSmall?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: display.titleLarge?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: body.titleMedium?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      titleSmall: body.titleSmall?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: body.bodyLarge?.copyWith(
        color: onSurface,
        height: 1.45,
      ),
      bodyMedium: body.bodyMedium?.copyWith(
        color: onSurface,
        height: 1.45,
      ),
      bodySmall: body.bodySmall?.copyWith(
        color: onSurfaceMuted,
        height: 1.4,
      ),
      labelLarge: body.labelLarge?.copyWith(
        color: onSurface,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
      ),
      labelMedium: body.labelMedium?.copyWith(
        color: onSurfaceMuted,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: body.labelSmall?.copyWith(
        color: onSurfaceMuted,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.4,
      ),
    );
  }

  /// Helper style for numeric scores so digits stay vertically aligned.
  static TextStyle tabularScore(TextStyle? base) {
    return (base ?? const TextStyle()).copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}
