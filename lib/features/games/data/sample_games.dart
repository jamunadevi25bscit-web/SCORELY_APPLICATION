import '../../../../app/theme/app_icons.dart';
import '../domain/models/traditional_game.dart';

/// Curated catalog of the 10 traditional Indian games featured in SCORELY.
abstract final class SampleGames {
  static const List<String> categories = [
    'All',
    'Board',
    'Dice',
    'Outdoor',
    'Skill',
    'Festival',
    'Martial Art',
  ];

  static const List<TraditionalGame> all = [
    TraditionalGame(
      id: 'pallanguzhi',
      name: 'Pallanguzhi',
      alsoKnownAs: 'Mancala / Ali Guli Mane',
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
      id: 'kabaddi',
      name: 'Kabaddi',
      alsoKnownAs: 'Chadugudu',
      region: 'Pan-India',
      category: 'Outdoor',
      players: '7 Players',
      duration: '40 min',
      difficulty: 'Hard',
      description:
          'An iconic contact team sport combining breath control, strategy, strength, and rapid escapes into opponent territory.',
      icon: AppIcons.users,
      accentTone: GameAccentTone.green,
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
      accentTone: GameAccentTone.brown,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'gilli-danda',
      name: 'Gilli Danda',
      alsoKnownAs: 'Kitti Pullu',
      region: 'Pan-India',
      category: 'Outdoor',
      players: '2+ Players',
      duration: '20–35 min',
      difficulty: 'Medium',
      description:
          'A timeless outdoor game played with two wooden sticks—flipping and striking the gilli for distance and precision.',
      icon: AppIcons.sparkles,
      accentTone: GameAccentTone.orange,
    ),
    TraditionalGame(
      id: 'lagori',
      name: 'Lagori',
      alsoKnownAs: 'Seven Stones / Pithoo',
      region: 'Karnataka & Pan-India',
      category: 'Outdoor',
      players: '4–10 Players',
      duration: '20–30 min',
      difficulty: 'Easy',
      description:
          'Two teams race to knock down and rebuild a stack of seven flat stones while dodging the defenders’ soft ball throws.',
      icon: AppIcons.layers,
      accentTone: GameAccentTone.green,
    ),
    TraditionalGame(
      id: 'uriadi',
      name: 'Uriadi',
      alsoKnownAs: 'Matki Phod',
      region: 'Tamil Nadu',
      category: 'Festival',
      players: '1+ / Team',
      duration: '15–25 min',
      difficulty: 'Medium',
      description:
          'A joyful festival game where a blindfolded player attempts to strike a swinging clay pot guided by cheers and rhythm.',
      icon: AppIcons.pot,
      accentTone: GameAccentTone.orange,
    ),
    TraditionalGame(
      id: 'paramapadham',
      name: 'Paramapadham',
      alsoKnownAs: 'Snakes & Ladders',
      region: 'Tamil Nadu & Ancient India',
      category: 'Board',
      players: '2–6 Players',
      duration: '20–35 min',
      difficulty: 'Easy',
      description:
          'The ancient spiritual precursor to Snakes and Ladders, teaching virtues and consequences along a 100-square journey.',
      icon: AppIcons.trophy,
      accentTone: GameAccentTone.brown,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'daayakattai',
      name: 'Daayakattai',
      alsoKnownAs: 'Dayakattam',
      region: 'Tamil Nadu',
      category: 'Dice',
      players: '2–4 Players',
      duration: '20–40 min',
      difficulty: 'Easy',
      description:
          'A lively race game using twin brass or wooden prism dice where players guide their coins home along outer and inner paths.',
      icon: AppIcons.dice,
      accentTone: GameAccentTone.green,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'bambaram',
      name: 'Bambaram',
      alsoKnownAs: 'Lattu / Spinning Top',
      region: 'Tamil Nadu',
      category: 'Skill',
      players: '1–4 Players',
      duration: '10–20 min',
      difficulty: 'Medium',
      description:
          'A beloved dexterity game using a grooved wooden top and coiled string to spin, scoop, and challenge rivals inside a circle.',
      icon: AppIcons.spin,
      accentTone: GameAccentTone.orange,
    ),
    TraditionalGame(
      id: 'silambam',
      name: 'Silambam',
      region: 'Tamil Nadu',
      category: 'Martial Art',
      players: '1–2 Players',
      duration: '20–45 min',
      difficulty: 'Hard',
      description:
          'An ancient Tamil bamboo-staff martial art blending rhythmic footwork, balance, speed, and defensive mastery.',
      icon: AppIcons.martial,
      accentTone: GameAccentTone.brown,
    ),
  ];

  static List<TraditionalGame> get featured =>
      all.where((game) => game.isFeatured).toList(growable: false);
}
