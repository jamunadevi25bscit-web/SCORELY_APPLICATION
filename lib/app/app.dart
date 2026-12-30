import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/services/storage_service.dart';
import '../features/home/providers/app_state_provider.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

class ScorelyApp extends StatelessWidget {
  const ScorelyApp({
    super.key,
    required this.storage,
    this.routerConfig,
  });

  final StorageService storage;
  final GoRouter? routerConfig;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<StorageService>.value(value: storage),
        ChangeNotifierProvider<AppStateProvider>(
          create: (_) => AppStateProvider(storage),
        ),
      ],
      child: Consumer<AppStateProvider>(
        builder: (context, appState, _) {
          return MaterialApp.router(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: appState.themeMode,
            routerConfig: routerConfig ?? AppRouter.router,
          );
        },
      ),
    );
  }
}
