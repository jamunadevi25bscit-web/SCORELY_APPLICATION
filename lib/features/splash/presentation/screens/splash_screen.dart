import 'dart:async';
import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/scorely_logo.dart';

/// Animated launch splash screen showcasing SCORELY's heritage logo,
/// application name, and "Discover. Play. Preserve." tagline.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.navigationDelay = AppConstants.splashDuration,
  });

  final Duration navigationDelay;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;
  late final Animation<double> _ringScale;

  Timer? _navTimer;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );

    _ringScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.75, curve: Curves.easeOutCubic),
    );
    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );
    _titleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.32, 0.75, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.32, 0.75, curve: Curves.easeOutCubic),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 1.0, curve: Curves.easeOut),
    );
    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.55, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();
    _navTimer = Timer(widget.navigationDelay, _goToHome);
  }

  void _goToHome() {
    if (!mounted || _hasNavigated) return;
    _hasNavigated = true;
    context.go(AppRoutes.home);
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.scorelyColors;
    final isDark = theme.brightness == Brightness.dark;

    final topColor = isDark ? AppColors.brownSurface : AppColors.creamSurface;
    final bottomColor = isDark ? AppColors.brownDark : AppColors.cream;
    final glowColor = colors.orange.withValues(alpha: isDark ? 0.16 : 0.12);
    final ringColorPrimary = colors.orange.withValues(alpha: isDark ? 0.22 : 0.18);
    final ringColorSecondary =
        colors.green.withValues(alpha: isDark ? 0.24 : 0.18);

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goToHome,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [topColor, bottomColor],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Subtle ambient radial halo behind logo
              Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      glowColor,
                      glowColor.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),

              // Decorative geometric kolam / mandala rings
              AnimatedBuilder(
                animation: _ringScale,
                builder: (context, _) {
                  final scale = 0.85 + (_ringScale.value * 0.15);
                  return Transform.scale(
                    scale: scale,
                    child: Opacity(
                      opacity: _ringScale.value,
                      child: CustomPaint(
                        size: const Size(340, 340),
                        painter: _HeritageRingsPainter(
                          primaryColor: ringColorPrimary,
                          secondaryColor: ringColorSecondary,
                        ),
                      ),
                    ),
                  );
                },
              ),

              // Core centered brand content
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingLg,
                    vertical: AppConstants.spacingXl,
                  ),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),

                      // Animated SCORELY logo emblem
                      FadeTransition(
                        opacity: _logoFade,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(38),
                              color: isDark
                                  ? AppColors.brownSurfaceHigh.withValues(
                                      alpha: 0.75,
                                    )
                                  : AppColors.creamSurface,
                              border: Border.all(
                                color: colors.orange.withValues(alpha: 0.35),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: colors.orange.withValues(
                                    alpha: isDark ? 0.18 : 0.14,
                                  ),
                                  blurRadius: 32,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: const ScorelyLogo(
                              size: 132,
                              borderRadius: 28,
                              showBorder: false,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingLg),

                      // Application name
                      FadeTransition(
                        opacity: _titleFade,
                        child: SlideTransition(
                          position: _titleSlide,
                          child: Text(
                            AppConstants.appName,
                            style: theme.textTheme.displaySmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: 4.5,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Ornamental divider
                      FadeTransition(
                        opacity: _titleFade,
                        child: _HeritageDivider(
                          primaryColor: colors.orange,
                          secondaryColor: colors.green,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Tagline: "Discover. Play. Preserve."
                      FadeTransition(
                        opacity: _taglineFade,
                        child: SlideTransition(
                          position: _taglineSlide,
                          child: Text(
                            AppConstants.appTagline,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.secondary,
                            ),
                          ),
                        ),
                      ),

                      const Spacer(flex: 3),

                      // Subtle bottom heritage subtitle & progress indicator
                      FadeTransition(
                        opacity: _taglineFade,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 112,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  minHeight: 4,
                                  color: colors.orange,
                                  backgroundColor:
                                      colors.green.withValues(alpha: 0.2),
                                ),
                              ),
                            ),
                            const SizedBox(height: AppConstants.spacingMd),
                            Text(
                              'TRADITIONAL INDIAN GAMES',
                              style: theme.textTheme.labelSmall?.copyWith(
                                letterSpacing: 1.8,
                                fontWeight: FontWeight.w600,
                                color: colors.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeritageDivider extends StatelessWidget {
  const _HeritageDivider({
    required this.primaryColor,
    required this.secondaryColor,
  });

  final Color primaryColor;
  final Color secondaryColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 1.5,
          decoration: BoxDecoration(
            color: secondaryColor.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(99),
          ),
        ),
        const SizedBox(width: 10),
        Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 36,
          height: 1.5,
          decoration: BoxDecoration(
            color: secondaryColor.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(99),
          ),
        ),
      ],
    );
  }
}

class _HeritageRingsPainter extends CustomPainter {
  const _HeritageRingsPainter({
    required this.primaryColor,
    required this.secondaryColor,
  });

  final Color primaryColor;
  final Color secondaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width * 0.48;
    final middleRadius = size.width * 0.39;

    final outerPaint = Paint()
      ..color = secondaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final middlePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawCircle(center, outerRadius, outerPaint);
    canvas.drawCircle(center, middleRadius, middlePaint);

    // Subtle kolam dot accents around the outer ring (8 cardinal & diagonal points)
    final dotPaintPrimary = Paint()..color = primaryColor;
    final dotPaintSecondary = Paint()..color = secondaryColor;

    for (var i = 0; i < 8; i++) {
      final angle = (math.pi / 4) * i;
      final point = Offset(
        center.dx + math.cos(angle) * outerRadius,
        center.dy + math.sin(angle) * outerRadius,
      );
      canvas.drawCircle(
        point,
        i.isEven ? 4.0 : 2.8,
        i.isEven ? dotPaintPrimary : dotPaintSecondary,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HeritageRingsPainter oldDelegate) {
    return oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor;
  }
}
