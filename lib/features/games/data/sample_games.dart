import '../../../../app/theme/app_icons.dart';
import '../domain/models/traditional_game.dart';

/// Curated starter catalog of traditional Indian games.
abstract final class SampleGames {
  static const List<String> categories = [
    'All',
    'Board',
    'Dice',
    'Outdoor',
    'Tabletop',
  ];

  static const List<TraditionalGame> all = [
    TraditionalGame(
      id: 'pallanguzhi',
      name: 'Pallanguzhi',
      region: 'Tamil Nadu',
      category: 'Board',
      players: '2 Players',
      duration: '15–25 min',
      difficulty: 'Easy',
      description:
          'A classic mancala board game played with cowrie shells or seeds across 14 carved pits, building counting skill and foresight.',
      icon: AppIcons.grid,
      accentTone: GameAccentTone.orange,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'dayakattam',
      name: 'Dayakattam',
      region: 'Tamil Nadu',
      category: 'Dice',
      players: '2–4 Players',
      duration: '20–40 min',
      difficulty: 'Easy',
      description:
          'A lively race game using twin brass or wooden prism dice where players guide their coins home along the outer and inner paths.',
      icon: AppIcons.dice,
      accentTone: GameAccentTone.green,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'pachisi',
      name: 'Pachisi',
      region: 'Ancient India',
      category: 'Board',
      players: '2–4 Players',
      duration: '30–45 min',
      difficulty: 'Medium',
      description:
          'Known as the royal cross-board game played on cloth with cowrie shells, Pachisi inspired modern board games worldwide.',
      icon: AppIcons.trophy,
      accentTone: GameAccentTone.brown,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'kho-kho',
      name: 'Kho-Kho',
      region: 'Maharashtra',
      category: 'Outdoor',
      players: '9–12 Players',
      duration: '20–30 min',
      difficulty: 'Medium',
      description:
          'A fast-paced traditional tag sport celebrating agility, quick reflexes, and seamless team coordination across the field.',
      icon: AppIcons.flame,
      accentTone: GameAccentTone.orange,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'kabaddi',
      name: 'Kabaddi',
      region: 'Pan-India',
      category: 'Outdoor',
      players: '7 Players',
      duration: '40 min',
      difficulty: 'Hard',
      description:
          'An iconic contact team sport combining breath control, strategy, strength, and rapid escapes into opponent territory.',
      icon: AppIcons.users,
      accentTone: GameAccentTone.green,
    ),
    TraditionalGame(
      id: 'carrom',
      name: 'Carrom',
      region: 'India',
      category: 'Tabletop',
      players: '2–4 Players',
      duration: '15–30 min',
      difficulty: 'Easy',
      description:
          'A beloved tabletop strike-and-pocket game demanding steady aim, gentle flicks, and smart rebound geometry.',
      icon: AppIcons.target,
      accentTone: GameAccentTone.brown,
    ),
    TraditionalGame(
      id: 'gilli-danda',
      name: 'Gilli-Danda',
      region: 'Pan-India',
      category: 'Outdoor',
      players: '2+ Players',
      duration: '20–35 min',
      difficulty: 'Medium',
      description:
          'A timeless rural street game played with two wooden sticks—flipping and striking the gilli for distance and precision.',
      icon: AppIcons.sparkles,
      accentTone: GameAccentTone.orange,
    ),
    TraditionalGame(
      id: 'chaupar',
      name: 'Chaupar',
      region: 'North India',
      category: 'Dice',
      players: '2–4 Players',
      duration: '30–50 min',
      difficulty: 'Medium',
      description:
          'An ancient strategic cross-shaped dice game played with long four-sided sticks, rich in royal folklore and partnerships.',
      icon: AppIcons.compass,
      accentTone: GameAccentTone.green,
    ),
  ];

  static List<TraditionalGame> get featured =>
      all.where((game) => game.isFeatured).toList(growable: false);
}
