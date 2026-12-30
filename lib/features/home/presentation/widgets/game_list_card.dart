import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_icons.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../games/domain/models/traditional_game.dart';
import 'featured_game_card.dart';

/// Compact horizontal list card for games displayed below Featured Games
/// and in live search results.
class GameListCard extends StatelessWidget {
  const GameListCard({
    super.key,
    required this.game,
    required this.onTap,
  });

  final TraditionalGame game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (badgeBg, badgeFg) = resolveGameToneColors(
      game.accentTone,
      theme.brightness,
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: Icon(game.icon, color: badgeFg, size: AppIcons.md),
              ),
              const SizedBox(width: AppConstants.spacingMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            game.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: AppConstants.spacingSm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            game.category,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSecondaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          AppIcons.mapPin,
                          size: 13,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(game.region, style: theme.textTheme.bodySmall),
                        const SizedBox(width: 12),
                        Icon(
                          AppIcons.clock,
                          size: 13,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(game.duration, style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                AppIcons.chevronRight,
                size: AppIcons.sm,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens a quick bottom sheet preview when a user taps a game card.
Future<void> showGamePreviewSheet(BuildContext context, TraditionalGame game) {
  final theme = Theme.of(context);
  final (badgeBg, badgeFg) = resolveGameToneColors(
    game.accentTone,
    theme.brightness,
  );

  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    backgroundColor: theme.colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.spacingLg,
            0,
            AppConstants.spacingLg,
            AppConstants.spacingLg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                    ),
                    child: Icon(game.icon, color: badgeFg, size: 28),
                  ),
                  const SizedBox(width: AppConstants.spacingMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(game.name, style: theme.textTheme.headlineSmall),
                        Text(
                          '${game.region} • ${game.category}',
                          style: theme.textTheme.bodySmall,
                        ),
                        if (game.alsoKnownAs != null)
                          Text(
                            'Also known as: ${game.alsoKnownAs}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacingMd),
              Text(game.description, style: theme.textTheme.bodyMedium),
              const SizedBox(height: AppConstants.spacingMd),
              Wrap(
                spacing: AppConstants.spacingSm,
                runSpacing: AppConstants.spacingSm,
                children: [
                  Chip(
                    avatar: const Icon(AppIcons.users, size: AppIcons.xs),
                    label: Text(game.players),
                  ),
                  Chip(
                    avatar: const Icon(AppIcons.clock, size: AppIcons.xs),
                    label: Text(game.duration),
                  ),
                  Chip(
                    avatar: const Icon(AppIcons.star, size: AppIcons.xs),
                    label: Text(game.difficulty),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacingLg),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close Preview'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
