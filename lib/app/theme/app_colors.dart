import 'package:material_ui/material_ui.dart';

/// Core brand color tokens for SCORELY: orange, green, cream, and brown.
abstract final class AppColors {
  // Orange — energetic primary accent
  static const Color orange = Color(0xFFE06D2B);
  static const Color orangeLight = Color(0xFFF4A261);
  static const Color orangeDark = Color(0xFFB84E14);
  static const Color orangeContainer = Color(0xFFFDE6D4);
  static const Color orangeContainerDark = Color(0xFF5E2B10);

  // Green — secondary / success & progress accent
  static const Color green = Color(0xFF3D7A5A);
  static const Color greenLight = Color(0xFF6FB38E);
  static const Color greenDark = Color(0xFF28543C);
  static const Color greenContainer = Color(0xFFD8ECE0);
  static const Color greenContainerDark = Color(0xFF1E3D2D);

  // Cream — warm light surfaces & dark-mode foregrounds
  static const Color cream = Color(0xFFFAF3E7);
  static const Color creamSurface = Color(0xFFFFFBF4);
  static const Color creamSurfaceHigh = Color(0xFFF2E6D3);
  static const Color creamOutline = Color(0xFFDECBB1);

  // Brown — rich espresso ink, icons & dark-mode surfaces
  static const Color brown = Color(0xFF4A3326);
  static const Color brownMuted = Color(0xFF7A5E4B);
  static const Color brownDark = Color(0xFF1F1611);
  static const Color brownSurface = Color(0xFF2B1F18);
  static const Color brownSurfaceHigh = Color(0xFF3A2A21);
  static const Color brownOutline = Color(0xFF594336);

  // Feedback colors
  static const Color error = Color(0xFFB9382C);
  static const Color errorLight = Color(0xFFF28B82);
  static const Color errorContainer = Color(0xFFF9DEDC);
  static const Color errorContainerDark = Color(0xFF5C1E19);
}

/// ThemeExtension exposing SCORELY's semantic brand colors directly from context.
@immutable
class ScorelyColors extends ThemeExtension<ScorelyColors> {
  const ScorelyColors({
    required this.orange,
    required this.green,
    required this.cream,
    required this.brown,
    required this.mutedText,
    required this.success,
    required this.warning,
  });

  final Color orange;
  final Color green;
  final Color cream;
  final Color brown;
  final Color mutedText;
  final Color success;
  final Color warning;

  static const ScorelyColors light = ScorelyColors(
    orange: AppColors.orange,
    green: AppColors.green,
    cream: AppColors.cream,
    brown: AppColors.brown,
    mutedText: AppColors.brownMuted,
    success: AppColors.green,
    warning: AppColors.orange,
  );

  static const ScorelyColors dark = ScorelyColors(
    orange: AppColors.orangeLight,
    green: AppColors.greenLight,
    cream: AppColors.cream,
    brown: AppColors.brownSurface,
    mutedText: Color(0xFFCBB6A2),
    success: AppColors.greenLight,
    warning: AppColors.orangeLight,
  );

  @override
  ScorelyColors copyWith({
    Color? orange,
    Color? green,
    Color? cream,
    Color? brown,
    Color? mutedText,
    Color? success,
    Color? warning,
  }) {
    return ScorelyColors(
      orange: orange ?? this.orange,
      green: green ?? this.green,
      cream: cream ?? this.cream,
      brown: brown ?? this.brown,
      mutedText: mutedText ?? this.mutedText,
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  @override
  ScorelyColors lerp(ThemeExtension<ScorelyColors>? other, double t) {
    if (other is! ScorelyColors) return this;
    return ScorelyColors(
      orange: Color.lerp(orange, other.orange, t) ?? orange,
      green: Color.lerp(green, other.green, t) ?? green,
      cream: Color.lerp(cream, other.cream, t) ?? cream,
      brown: Color.lerp(brown, other.brown, t) ?? brown,
      mutedText: Color.lerp(mutedText, other.mutedText, t) ?? mutedText,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
    );
  }
}

extension ScorelyColorsContext on BuildContext {
  ScorelyColors get scorelyColors =>
      Theme.of(this).extension<ScorelyColors>() ?? ScorelyColors.light;
}
