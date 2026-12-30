import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/games/presentation/screens/games_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static GoRouter createRouter({
    String initialLocation = AppRoutes.splash,
  }) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          name: 'splash',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.home,
          name: 'home',
          pageBuilder: (context, state) => CustomTransitionPage<void>(
            key: state.pageKey,
            transitionDuration: const Duration(milliseconds: 450),
            transitionsBuilder: (context, animation, _, child) {
              return FadeTransition(
                opacity: CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOut,
                ),
                child: child,
              );
            },
            child: const HomeScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.games,
          name: 'games',
          builder: (context, state) => const GamesScreen(isStandalone: true),
        ),
      ],
    );
  }

  static final GoRouter router = createRouter();
}
