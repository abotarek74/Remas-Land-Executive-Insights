import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Locale-aware typography using Cairo for Arabic and Inter for English.
abstract final class AppTypography {
  static bool isArabic(Locale locale) => locale.languageCode == 'ar';

  static String fontFamilyForLocale(Locale locale) =>
      isArabic(locale) ? 'Cairo' : 'Inter';

  /// Numeric KPI style using Inter with tabular figures across both locales.
  static TextStyle kpiStyle(
    BuildContext context, {
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.w700,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? Theme.of(context).colorScheme.onSurface,
      height: height,
      letterSpacing: letterSpacing,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static TextTheme buildTextTheme({
    required ColorScheme colorScheme,
    required Locale locale,
  }) {
    final baseTheme = colorScheme.brightness == Brightness.dark
        ? Typography.material2021().white
        : Typography.material2021().black;

    final fontTextTheme = isArabic(locale)
        ? GoogleFonts.cairoTextTheme(baseTheme)
        : GoogleFonts.interTextTheme(baseTheme);

    final colored = fontTextTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );

    return colored.copyWith(
      displaySmall: colored.displaySmall?.copyWith(
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
      headlineMedium: colored.headlineMedium?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.25,
      ),
      headlineSmall: colored.headlineSmall?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
      titleLarge: colored.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      titleMedium: colored.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      titleSmall: colored.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      bodyLarge: colored.bodyLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.45,
      ),
      bodyMedium: colored.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
      ),
      bodySmall: colored.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
      ),
      labelLarge: colored.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: colored.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: colored.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
