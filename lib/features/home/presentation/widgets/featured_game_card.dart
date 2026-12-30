import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_icons.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../games/domain/models/traditional_game.dart';

/// Resolves SCORELY's warm banner colors for a [GameAccentTone].
(Color bg, Color fg) resolveGameToneColors(
  GameAccentTone tone,
  Brightness brightness,
) {
  final isDark = brightness == Brightness.dark;
  return switch (tone) {
    GameAccentTone.orange => (
        isDark ? AppColors.orangeContainerDark : AppColors.orange,
        isDark ? AppColors.orangeContainer : AppColors.creamSurface,
      ),
    GameAccentTone.green => (
        isDark ? AppColors.greenContainerDark : AppColors.green,
        isDark ? AppColors.greenContainer : AppColors.creamSurface,
      ),
    GameAccentTone.brown => (
        isDark ? AppColors.brownSurfaceHigh : AppColors.brown,
        AppColors.cream,
      ),
  };
}

/// Horizontal showcase card for featured traditional Indian games on Home.
class FeaturedGameCard extends StatelessWidget {
  const FeaturedGameCard({
    super.key,
    required this.game,
    required this.onTap,
  });

  final TraditionalGame game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (bannerBg, bannerFg) = resolveGameToneColors(
      game.accentTone,
      theme.brightness,
    );

    return SizedBox(
      width: 220,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Accent heritage banner
              Container(
                height: 92,
                width: double.infinity,
                color: bannerBg,
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: bannerFg.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            game.category,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: bannerFg,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                        Icon(game.icon, color: bannerFg, size: AppIcons.md),
                      ],
                    ),
                    Text(
                      game.region,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: bannerFg.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),

              // Card details
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        game.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppConstants.spacingXs),
                      Expanded(
                        child: Text(
                          game.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingSm),
                      Row(
                        children: [
                          Icon(
                            AppIcons.users,
                            size: 14,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              game.players,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall,
                            ),
                          ),
                          Icon(
                            AppIcons.chevronRight,
                            size: AppIcons.xs,
                            color: theme.colorScheme.primary,
                          ),
                        ],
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
