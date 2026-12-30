import 'package:material_ui/material_ui.dart';

/// Represents a traditional Indian game featured in SCORELY.
@immutable
class TraditionalGame {
  const TraditionalGame({
    required this.id,
    required this.name,
    required this.region,
    required this.category,
    required this.players,
    required this.duration,
    required this.difficulty,
    required this.description,
    required this.icon,
    required this.accentTone,
    this.alsoKnownAs,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String region;
  final String category;
  final String players;
  final String duration;
  final String difficulty;
  final String description;
  final IconData icon;
  final GameAccentTone accentTone;
  final String? alsoKnownAs;
  final bool isFeatured;
}

/// Maps each game card to one of SCORELY's warm heritage brand tones.
enum GameAccentTone { orange, green, brown }
