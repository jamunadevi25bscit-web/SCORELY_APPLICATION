import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Centralized icon tokens and sizing scale for consistent iconography across SCORELY.
abstract final class AppIcons {
  // Standard icon sizes
  static const double xs = 16;
  static const double sm = 20;
  static const double md = 24;
  static const double lg = 32;
  static const double xl = 48;

  // Brand & navigation
  static const IconData trophy = LucideIcons.trophy;
  static const IconData home = LucideIcons.house;
  static const IconData compass = LucideIcons.compass;
  static const IconData stats = LucideIcons.chartColumn;
  static const IconData history = LucideIcons.history;
  static const IconData profile = LucideIcons.user;
  static const IconData settings = LucideIcons.settings;

  // Theme & appearance
  static const IconData sun = LucideIcons.sun;
  static const IconData moon = LucideIcons.moon;
  static const IconData palette = LucideIcons.palette;

  // Games & metadata
  static const IconData grid = LucideIcons.layoutGrid;
  static const IconData list = LucideIcons.list;
  static const IconData dice = LucideIcons.dices;
  static const IconData target = LucideIcons.target;
  static const IconData flame = LucideIcons.flame;
  static const IconData sparkles = LucideIcons.sparkles;
  static const IconData layers = LucideIcons.layers;
  static const IconData spin = LucideIcons.loaderPinwheel;
  static const IconData martial = LucideIcons.swords;
  static const IconData pot = LucideIcons.award;
  static const IconData users = LucideIcons.users;
  static const IconData clock = LucideIcons.clock;
  static const IconData mapPin = LucideIcons.mapPin;

  // Actions & feedback
  static const IconData add = LucideIcons.plus;
  static const IconData edit = LucideIcons.pencil;
  static const IconData delete = LucideIcons.trash2;
  static const IconData check = LucideIcons.circleCheck;
  static const IconData info = LucideIcons.info;
  static const IconData search = LucideIcons.search;
  static const IconData close = LucideIcons.x;
  static const IconData arrowRight = LucideIcons.arrowRight;
  static const IconData chevronRight = LucideIcons.chevronRight;
  static const IconData star = LucideIcons.star;
}
