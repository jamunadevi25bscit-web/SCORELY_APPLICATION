import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app/app.dart';
import 'package:scorely/app/router/app_router.dart';
import 'package:scorely/app/router/app_routes.dart';
import 'package:scorely/app/theme/app_colors.dart';
import 'package:scorely/app/theme/app_theme.dart';
import 'package:scorely/core/constants/app_constants.dart';
import 'package:scorely/core/services/storage_service.dart';
import 'package:scorely/core/widgets/scorely_logo.dart';
import 'package:scorely/features/games/data/sample_games.dart';
import 'package:scorely/features/home/presentation/screens/home_screen.dart';
import 'package:scorely/features/home/presentation/widgets/game_list_card.dart';
import 'package:scorely/features/splash/presentation/screens/splash_screen.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('Light and dark themes configure orange, green, cream, and brown', () {
    final light = AppTheme.light;
    final dark = AppTheme.dark;

    expect(light.colorScheme.primary, AppColors.orange);
    expect(light.colorScheme.secondary, AppColors.green);
    expect(light.scaffoldBackgroundColor, AppColors.cream);
    expect(light.colorScheme.onSurface, AppColors.brown);
    expect(light.extension<ScorelyColors>(), isNotNull);

    expect(dark.colorScheme.primary, AppColors.orangeLight);
    expect(dark.colorScheme.secondary, AppColors.greenLight);
    expect(dark.scaffoldBackgroundColor, AppColors.brownDark);
    expect(dark.colorScheme.onSurface, AppColors.cream);
    expect(dark.extension<ScorelyColors>(), isNotNull);
  });

  test('Catalog contains all 10 required traditional Indian games', () {
    final names = SampleGames.all.map((game) => game.name).toList();
    expect(names, [
      'Pallanguzhi',
      'Kabaddi',
      'Kho-Kho',
      'Gilli Danda',
      'Lagori',
      'Uriadi',
      'Paramapadham',
      'Daayakattai',
      'Bambaram',
      'Silambam',
    ]);
  });

  testWidgets('Splash screen shows logo, name, tagline, and navigates home', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final router = AppRouter.createRouter(initialLocation: AppRoutes.splash);

    await tester.pumpWidget(ScorelyApp(storage: storage, routerConfig: router));
    await tester.pump(const Duration(milliseconds: 1200));

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(ScorelyLogo), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Discover. Play. Preserve.'), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('Home screen renders welcome, search, featured games, and nav', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final router = AppRouter.createRouter(initialLocation: AppRoutes.home);

    await tester.pumpWidget(ScorelyApp(storage: storage, routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.byType(ScorelyLogo), findsWidgets);
    expect(find.text('Vanakkam! Welcome'), findsOneWidget);
    expect(find.text('Explore Games'), findsOneWidget);
    expect(find.text('Featured Games'), findsOneWidget);
    expect(find.text('Pallanguzhi'), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);

    // Search filters games in real time
    await tester.enterText(find.byType(TextField).first, 'Daayakattai');
    await tester.pumpAndSettle();
    expect(find.text('Matching Games (1)'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(GameListCard),
        matching: find.text('Daayakattai'),
      ),
      findsOneWidget,
    );

    // Explore button switches to GamesScreen (10 traditional games)
    await tester.tap(find.text('Explore Games'));
    await tester.pumpAndSettle();
    expect(find.text('Traditional Games'), findsOneWidget);
    expect(find.text('10 of 10 heritage games'), findsOneWidget);

    // Bottom navigation switches to Scores tab
    await tester.tap(find.text('Scores'));
    await tester.pumpAndSettle();
    expect(find.text('Score Tracker'), findsOneWidget);

    // Theme toggle still works
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
  });

  testWidgets('GamesScreen displays all 10 games and toggles grid/list view', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final router = AppRouter.createRouter(initialLocation: AppRoutes.games);

    await tester.pumpWidget(ScorelyApp(storage: storage, routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('10 of 10 heritage games'), findsOneWidget);

    // Toggle to list view and verify all 10 game names appear when scrolled
    await tester.tap(find.byTooltip('Switch to list view'));
    await tester.pumpAndSettle();

    for (final game in SampleGames.all) {
      await tester.scrollUntilVisible(
        find.text(game.name),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(game.name), findsOneWidget);
    }
  });
}
