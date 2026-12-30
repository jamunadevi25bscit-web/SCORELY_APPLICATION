import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_icons.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../home/presentation/widgets/game_list_card.dart';
import '../../data/sample_games.dart';
import '../../domain/models/traditional_game.dart';
import '../widgets/game_grid_card.dart';

/// Displays SCORELY's catalog of 10 traditional Indian games with search,
/// category filters, and a grid/list view switcher.
class GamesScreen extends StatefulWidget {
  const GamesScreen({
    super.key,
    this.isStandalone = false,
  });

  /// When true, wraps the screen in a [Scaffold] with its own [AppBar].
  final bool isStandalone;

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _isGridView = true;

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
      final alias = game.alsoKnownAs?.toLowerCase() ?? '';
      final matchesQuery = query.isEmpty ||
          game.name.toLowerCase().contains(query) ||
          alias.contains(query) ||
          game.region.toLowerCase().contains(query) ||
          game.category.toLowerCase().contains(query) ||
          game.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList(growable: false);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.scorelyColors;
    final games = _filteredGames;

    final body = CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.spacingMd,
            AppConstants.spacingSm,
            AppConstants.spacingMd,
            AppConstants.spacingSm,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row + Grid/List toggle
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Traditional Games',
                            style: theme.textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${games.length} of ${SampleGames.all.length} heritage games',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: _isGridView
                          ? 'Switch to list view'
                          : 'Switch to grid view',
                      onPressed: () =>
                          setState(() => _isGridView = !_isGridView),
                      icon: Icon(
                        _isGridView ? AppIcons.list : AppIcons.grid,
                        size: AppIcons.sm,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spacingMd),

                // Search bar
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search by name, alias, or region...',
                    prefixIcon: const Icon(AppIcons.search, size: AppIcons.sm),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            onPressed: _clearSearch,
                            icon: const Icon(AppIcons.close, size: AppIcons.sm),
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),

                // Category filter chips
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: SampleGames.categories.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(width: AppConstants.spacingSm),
                    itemBuilder: (context, index) {
                      final category = SampleGames.categories[index];
                      return ChoiceChip(
                        label: Text(category),
                        selected: category == _selectedCategory,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // Empty state or Grid / List of games
        if (games.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            sliver: SliverToBoxAdapter(
              child: Card(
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
                        'No games match your filter',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Try clearing your search or choosing "All".',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        else if (_isGridView)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.spacingMd,
              AppConstants.spacingSm,
              AppConstants.spacingMd,
              AppConstants.spacingLg,
            ),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: gamesGridSpacing,
                mainAxisSpacing: gamesGridSpacing,
                childAspectRatio: 0.92,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final game = games[index];
                  return GameGridCard(
                    game: game,
                    onTap: () => showGamePreviewSheet(context, game),
                  );
                },
                childCount: games.length,
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.spacingMd,
              AppConstants.spacingSm,
              AppConstants.spacingMd,
              AppConstants.spacingLg,
            ),
            sliver: SliverList.separated(
              itemCount: games.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: AppConstants.spacingSm + 2),
              itemBuilder: (context, index) {
                final game = games[index];
                return GameListCard(
                  game: game,
                  onTap: () => showGamePreviewSheet(context, game),
                );
              },
            ),
          ),
      ],
    );

    if (!widget.isStandalone) return body;

    return Scaffold(
      appBar: AppBar(title: const Text('Games')),
      body: SafeArea(child: body),
    );
  }
}
