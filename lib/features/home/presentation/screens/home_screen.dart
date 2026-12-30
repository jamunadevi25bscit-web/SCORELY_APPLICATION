import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_icons.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/scorely_logo.dart';
import '../../../games/data/sample_games.dart';
import '../../../games/domain/models/traditional_game.dart';
import '../../providers/app_state_provider.dart';
import '../widgets/featured_game_card.dart';
import '../widgets/game_list_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedNavIndex = 0;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TraditionalGame> get _filteredGames {
    final query = _searchQuery.trim().toLowerCase();
    return SampleGames.all.where((game) {
      final matchesCategory =
          _selectedCategory == 'All' || game.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          game.name.toLowerCase().contains(query) ||
          game.region.toLowerCase().contains(query) ||
          game.category.toLowerCase().contains(query) ||
          game.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList(growable: false);
  }

  void _selectTab(int index) {
    setState(() => _selectedNavIndex = index);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = context.watch<AppStateProvider>();
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const ScorelyLogoLockup(logoSize: 30),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: appState.toggleTheme,
            icon: Icon(isDark ? AppIcons.sun : AppIcons.moon),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedNavIndex,
          children: [
            _HomeTabContent(
              searchController: _searchController,
              searchQuery: _searchQuery,
              selectedCategory: _selectedCategory,
              filteredGames: _filteredGames,
              onSearchChanged: (value) => setState(() => _searchQuery = value),
              onClearSearch: _clearSearch,
              onCategorySelected: (category) =>
                  setState(() => _selectedCategory = category),
              onExplorePressed: () => _selectTab(1),
            ),
            _ExploreTabContent(
              games: SampleGames.all,
              onGameTap: (game) => showGamePreviewSheet(context, game),
            ),
            const _PlaceholderTabContent(
              icon: AppIcons.stats,
              title: 'Score Tracker',
              subtitle:
                  'Match scoreboards, win streaks, and player stats will appear here.',
            ),
            const _PlaceholderTabContent(
              icon: AppIcons.profile,
              title: 'Your Profile',
              subtitle:
                  'Saved games, favorites, and heritage preferences are coming soon.',
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedNavIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(AppIcons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.compass),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.stats),
            label: 'Scores',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.profile),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeTabContent extends StatelessWidget {
  const _HomeTabContent({
    required this.searchController,
    required this.searchQuery,
    required this.selectedCategory,
    required this.filteredGames,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onCategorySelected,
    required this.onExplorePressed,
  });

  final TextEditingController searchController;
  final String searchQuery;
  final String selectedCategory;
  final List<TraditionalGame> filteredGames;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<String> onCategorySelected;
  final VoidCallback onExplorePressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.scorelyColors;
    final isDark = theme.brightness == Brightness.dark;
    final isFiltering = searchQuery.trim().isNotEmpty || selectedCategory != 'All';

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppConstants.spacingMd,
        AppConstants.spacingSm,
        AppConstants.spacingMd,
        AppConstants.spacingLg,
      ),
      children: [
        // Welcome hero card with Explore CTA button
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [AppColors.brownSurfaceHigh, AppColors.brownSurface]
                  : [AppColors.brown, const Color(0xFF634432)],
            ),
            border: Border.all(
              color: colors.orange.withValues(alpha: 0.28),
            ),
          ),
          padding: const EdgeInsets.all(AppConstants.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Vanakkam! Welcome',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppColors.cream,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Rediscover timeless Indian games, learn rules, and track every match.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.cream.withValues(alpha: 0.86),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacingMd),
                  const ScorelyLogo(
                    size: 56,
                    borderRadius: 14,
                    showBorder: false,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacingMd),
              FilledButton.icon(
                onPressed: onExplorePressed,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.orange,
                  foregroundColor: AppColors.creamSurface,
                ),
                icon: const Icon(AppIcons.compass, size: AppIcons.sm),
                label: const Text('Explore Games'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.spacingMd),

        // Search bar
        TextField(
          controller: searchController,
          onChanged: onSearchChanged,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Search games, regions, or categories...',
            prefixIcon: const Icon(AppIcons.search, size: AppIcons.sm),
            suffixIcon: searchQuery.isNotEmpty
                ? IconButton(
                    tooltip: 'Clear search',
                    onPressed: onClearSearch,
                    icon: const Icon(AppIcons.close, size: AppIcons.sm),
                  )
                : null,
          ),
        ),
        const SizedBox(height: AppConstants.spacingMd),

        // Category chips
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: SampleGames.categories.length,
            separatorBuilder: (_, _) =>
                const SizedBox(width: AppConstants.spacingSm),
            itemBuilder: (context, index) {
              final category = SampleGames.categories[index];
              final isSelected = category == selectedCategory;
              return ChoiceChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (_) => onCategorySelected(category),
              );
            },
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),

        // Featured Games carousel
        if (!isFiltering) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Featured Games', style: theme.textTheme.titleLarge),
              TextButton.icon(
                onPressed: onExplorePressed,
                iconAlignment: IconAlignment.end,
                icon: const Icon(AppIcons.arrowRight, size: AppIcons.xs),
                label: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spacingSm),
          SizedBox(
            height: 224,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              itemCount: SampleGames.featured.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(width: AppConstants.spacingMd - 4),
              itemBuilder: (context, index) {
                final game = SampleGames.featured[index];
                return FeaturedGameCard(
                  game: game,
                  onTap: () => showGamePreviewSheet(context, game),
                );
              },
            ),
          ),
          const SizedBox(height: AppConstants.spacingLg),
        ],

        // Popular / Filtered Games list
        Text(
          isFiltering ? 'Matching Games (${filteredGames.length})' : 'Popular Heritage Games',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: AppConstants.spacingSm),
        if (filteredGames.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingLg),
              child: Column(
                children: [
                  Icon(
                    AppIcons.search,
                    size: AppIcons.lg,
                    color: colors.mutedText,
                  ),
                  const SizedBox(height: AppConstants.spacingSm),
                  Text(
                    'No games found',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Try searching for Pallanguzhi, Dayakattam, or Kabaddi.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          )
        else
          ...filteredGames.map(
            (game) => Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.spacingSm + 2),
              child: GameListCard(
                game: game,
                onTap: () => showGamePreviewSheet(context, game),
              ),
            ),
          ),
      ],
    );
  }
}

class _ExploreTabContent extends StatelessWidget {
  const _ExploreTabContent({
    required this.games,
    required this.onGameTap,
  });

  final List<TraditionalGame> games;
  final ValueChanged<TraditionalGame> onGameTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        Text('Explore Traditional Games', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(
          'Browse ${games.length} classic games preserved across India.',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: AppConstants.spacingMd),
        ...games.map(
          (game) => Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.spacingSm + 2),
            child: GameListCard(
              game: game,
              onTap: () => onGameTap(game),
            ),
          ),
        ),
      ],
    );
  }
}

class _PlaceholderTabContent extends StatelessWidget {
  const _PlaceholderTabContent({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingLg),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacingLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                  ),
                  child: Icon(
                    icon,
                    color: theme.colorScheme.onSecondaryContainer,
                    size: 28,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: AppConstants.spacingSm),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
