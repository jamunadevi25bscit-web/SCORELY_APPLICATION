import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import 'app_colors.dart';
import 'app_icons.dart';
import 'app_typography.dart';

abstract final class AppTheme {
  static ThemeData get light => _buildTheme(Brightness.light);

  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = isDark ? _darkColorScheme : _lightColorScheme;
    final palette = isDark ? ScorelyColors.dark : ScorelyColors.light;
    final textTheme = AppTypography.buildTextTheme(
      onSurface: colorScheme.onSurface,
      onSurfaceMuted: palette.mutedText,
    );
    final scaffoldBg = isDark ? AppColors.brownDark : AppColors.cream;
    final surfaceHigh = isDark
        ? AppColors.brownSurfaceHigh
        : AppColors.creamSurfaceHigh;
    final radiusMd = BorderRadius.circular(AppConstants.radiusMd);
    final radiusLg = BorderRadius.circular(AppConstants.radiusLg);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      iconTheme: IconThemeData(color: colorScheme.onSurface, size: AppIcons.md),
      primaryIconTheme: IconThemeData(
        color: colorScheme.onPrimary,
        size: AppIcons.md,
      ),
      extensions: [palette],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
        iconTheme: IconThemeData(color: colorScheme.onSurface, size: AppIcons.md),
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: colorScheme.onSurface,
          letterSpacing: 0.6,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radiusLg,
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: radiusMd),
          textStyle: textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: radiusMd),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.onSurface,
          side: BorderSide(color: colorScheme.outline),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: radiusMd),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: radiusMd),
          textStyle: textTheme.labelLarge,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.secondary,
        foregroundColor: colorScheme.onSecondary,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: radiusLg),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceHigh,
        hintStyle: textTheme.bodyMedium?.copyWith(color: palette.mutedText),
        labelStyle: textTheme.bodyMedium?.copyWith(color: palette.mutedText),
        prefixIconColor: palette.mutedText,
        suffixIconColor: palette.mutedText,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingMd,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: radiusMd,
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radiusMd,
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radiusMd,
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radiusMd,
          borderSide: BorderSide(color: colorScheme.error),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceHigh,
        selectedColor: colorScheme.secondaryContainer,
        labelStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onSurface,
        ),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onSecondaryContainer,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        elevation: 0,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? colorScheme.primary : palette.mutedText,
            size: AppIcons.md,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: isSelected ? colorScheme.onSurface : palette.mutedText,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colorScheme.onSurface,
        textColor: colorScheme.onSurface,
        shape: RoundedRectangleBorder(borderRadius: radiusMd),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.cream : AppColors.brown,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: isDark ? AppColors.brownDark : AppColors.cream,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radiusMd),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: radiusLg),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
        linearTrackColor: colorScheme.primaryContainer,
      ),
    );
  }

  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.orange,
    onPrimary: AppColors.creamSurface,
    primaryContainer: AppColors.orangeContainer,
    onPrimaryContainer: AppColors.orangeDark,
    secondary: AppColors.green,
    onSecondary: AppColors.creamSurface,
    secondaryContainer: AppColors.greenContainer,
    onSecondaryContainer: AppColors.greenDark,
    tertiary: AppColors.brown,
    onTertiary: AppColors.cream,
    tertiaryContainer: AppColors.creamSurfaceHigh,
    onTertiaryContainer: AppColors.brown,
    error: AppColors.error,
    onError: AppColors.creamSurface,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.error,
    surface: AppColors.creamSurface,
    onSurface: AppColors.brown,
    onSurfaceVariant: AppColors.brownMuted,
    surfaceContainerHighest: AppColors.creamSurfaceHigh,
    outline: AppColors.brownMuted,
    outlineVariant: AppColors.creamOutline,
    shadow: AppColors.brownDark,
    scrim: AppColors.brownDark,
    inverseSurface: AppColors.brown,
    onInverseSurface: AppColors.cream,
    inversePrimary: AppColors.orangeLight,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.orangeLight,
    onPrimary: AppColors.brownDark,
    primaryContainer: AppColors.orangeContainerDark,
    onPrimaryContainer: AppColors.orangeContainer,
    secondary: AppColors.greenLight,
    onSecondary: AppColors.brownDark,
    secondaryContainer: AppColors.greenContainerDark,
    onSecondaryContainer: AppColors.greenContainer,
    tertiary: AppColors.cream,
    onTertiary: AppColors.brownDark,
    tertiaryContainer: AppColors.brownSurfaceHigh,
    onTertiaryContainer: AppColors.cream,
    error: AppColors.errorLight,
    onError: AppColors.brownDark,
    errorContainer: AppColors.errorContainerDark,
    onErrorContainer: AppColors.errorContainer,
    surface: AppColors.brownSurface,
    onSurface: AppColors.cream,
    onSurfaceVariant: Color(0xFFCBB6A2),
    surfaceContainerHighest: AppColors.brownSurfaceHigh,
    outline: Color(0xFF9C816B),
    outlineVariant: AppColors.brownOutline,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: AppColors.cream,
    onInverseSurface: AppColors.brownDark,
    inversePrimary: AppColors.orange,
  );
}
