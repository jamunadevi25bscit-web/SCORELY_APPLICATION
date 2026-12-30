import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';

/// Displays the SCORELY cultural heritage emblem, inspired by Pachisi,
/// Pallanguzhi, Dayakattam, and kolam mandala artistry.
class ScorelyLogo extends StatelessWidget {
  const ScorelyLogo({
    super.key,
    this.size = 64,
    this.borderRadius,
    this.showBorder = true,
  });

  final double size;
  final double? borderRadius;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(borderRadius ?? size * 0.24);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: showBorder
            ? Border.all(
                color: theme.colorScheme.outlineVariant,
                width: size >= 64 ? 1.5 : 1,
              )
            : null,
        boxShadow: size >= 64
            ? [
                BoxShadow(
                  color: theme.colorScheme.shadow.withValues(alpha: 0.14),
                  blurRadius: size * 0.18,
                  offset: Offset(0, size * 0.06),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Image.asset(
          AppConstants.logoAssetPath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          semanticLabel: '${AppConstants.appName} logo',
        ),
      ),
    );
  }
}

/// Horizontal lockup combining the [ScorelyLogo] emblem with the wordmark.
class ScorelyLogoLockup extends StatelessWidget {
  const ScorelyLogoLockup({
    super.key,
    this.logoSize = 32,
    this.showTagline = false,
  });

  final double logoSize;
  final bool showTagline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ScorelyLogo(size: logoSize, showBorder: false),
        const SizedBox(width: AppConstants.spacingSm + 2),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppConstants.appName,
              style: (showTagline
                      ? theme.textTheme.headlineSmall
                      : theme.textTheme.titleLarge)
                  ?.copyWith(letterSpacing: 1.0, fontWeight: FontWeight.w800),
            ),
            if (showTagline)
              Text(
                AppConstants.appTagline,
                style: theme.textTheme.bodySmall,
              ),
          ],
        ),
      ],
    );
  }
}
