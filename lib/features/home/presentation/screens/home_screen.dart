import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_icons.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/constants/app_constants.dart';
import '../../providers/app_state_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.scorelyColors;
    final appState = context.watch<AppStateProvider>();
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AppIcons.trophy, color: theme.colorScheme.primary, size: 22),
            const SizedBox(width: AppConstants.spacingSm),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: appState.toggleTheme,
            icon: Icon(isDark ? AppIcons.sun : AppIcons.moon),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            // Hero brand & typography preview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(
                              AppConstants.radiusMd,
                            ),
                          ),
                          child: Icon(
                            AppIcons.palette,
                            color: theme.colorScheme.onPrimaryContainer,
                            size: AppIcons.md,
                          ),
                        ),
                        const SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Material 3 Theme',
                                style: theme.textTheme.titleLarge,
                              ),
                              Text(
                                'Plus Jakarta Sans & DM Sans',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '100',
                          style: AppTypography.tabularScore(
                            theme.textTheme.headlineMedium?.copyWith(
                              color: theme.colorScheme.secondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingMd),
                    Text(
                      'Warm cream surfaces, espresso brown ink, energetic orange actions, and fresh green highlights.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),

            // Brand color palette swatches
            Text('Color Palette', style: theme.textTheme.titleMedium),
            const SizedBox(height: AppConstants.spacingSm),
            Row(
              children: [
                Expanded(
                  child: _ColorSwatchTile(
                    label: 'Orange',
                    color: colors.orange,
                    textColor: AppColors.creamSurface,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: _ColorSwatchTile(
                    label: 'Green',
                    color: colors.green,
                    textColor: AppColors.creamSurface,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: _ColorSwatchTile(
                    label: 'Cream',
                    color: AppColors.cream,
                    textColor: AppColors.brown,
                    bordered: true,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: _ColorSwatchTile(
                    label: 'Brown',
                    color: AppColors.brown,
                    textColor: AppColors.cream,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingMd),

            // Material 3 component preview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Components & Icons', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppConstants.spacingMd),
                    Wrap(
                      spacing: AppConstants.spacingSm,
                      runSpacing: AppConstants.spacingSm,
                      children: [
                        FilledButton.icon(
                          onPressed: () {},
                          icon: const Icon(AppIcons.add, size: AppIcons.sm),
                          label: const Text('Primary'),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () {},
                          style: FilledButton.styleFrom(
                            backgroundColor:
                                theme.colorScheme.secondaryContainer,
                            foregroundColor:
                                theme.colorScheme.onSecondaryContainer,
                          ),
                          icon: const Icon(AppIcons.check, size: AppIcons.sm),
                          label: const Text('Secondary'),
                        ),
                        OutlinedButton.icon(
                          onPressed: appState.toggleTheme,
                          icon: Icon(
                            isDark ? AppIcons.sun : AppIcons.moon,
                            size: AppIcons.sm,
                          ),
                          label: Text(isDark ? 'Light' : 'Dark'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingMd),
                    const TextField(
                      decoration: InputDecoration(
                        hintText: 'Search scores or matches...',
                        prefixIcon: Icon(AppIcons.search, size: AppIcons.sm),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingMd),
                    const Wrap(
                      spacing: AppConstants.spacingSm,
                      runSpacing: AppConstants.spacingSm,
                      children: [
                        Chip(
                          avatar: Icon(AppIcons.stats, size: AppIcons.xs),
                          label: Text('Stats'),
                        ),
                        Chip(
                          avatar: Icon(AppIcons.history, size: AppIcons.xs),
                          label: Text('History'),
                        ),
                        Chip(
                          avatar: Icon(AppIcons.star, size: AppIcons.xs),
                          label: Text('Favorites'),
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
      floatingActionButton: FloatingActionButton(
        tooltip: 'Quick action',
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('SCORELY theme is ready!')),
          );
        },
        child: const Icon(AppIcons.add),
      ),
    );
  }
}

class _ColorSwatchTile extends StatelessWidget {
  const _ColorSwatchTile({
    required this.label,
    required this.color,
    required this.textColor,
    this.bordered = false,
  });

  final String label;
  final Color color;
  final Color textColor;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 76,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        border: bordered
            ? Border.all(color: theme.colorScheme.outlineVariant)
            : null,
      ),
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(AppConstants.spacingSm),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
