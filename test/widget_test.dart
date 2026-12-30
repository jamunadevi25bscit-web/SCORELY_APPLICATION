import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app/app.dart';
import 'package:scorely/app/theme/app_colors.dart';
import 'package:scorely/app/theme/app_theme.dart';
import 'package:scorely/core/constants/app_constants.dart';
import 'package:scorely/core/services/storage_service.dart';
import 'package:scorely/core/widgets/scorely_logo.dart';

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

  testWidgets('SCORELY logo and theme preview render and toggle theme mode', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();

    await tester.pumpWidget(ScorelyApp(storage: storage));
    await tester.pumpAndSettle();

    expect(find.byType(ScorelyLogo), findsWidgets);
    expect(find.text(AppConstants.appName), findsWidgets);
    expect(find.text('Orange'), findsOneWidget);
    expect(find.text('Green'), findsOneWidget);
    expect(find.text('Cream'), findsOneWidget);
    expect(find.text('Brown'), findsOneWidget);

    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
  });
}
