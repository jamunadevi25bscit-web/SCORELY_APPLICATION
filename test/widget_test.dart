import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app/app.dart';
import 'package:scorely/core/constants/app_constants.dart';
import 'package:scorely/core/services/storage_service.dart';

void main() {
  testWidgets('SCORELY starter screen renders', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();

    await tester.pumpWidget(ScorelyApp(storage: storage));
    await tester.pumpAndSettle();

    expect(find.text(AppConstants.appName), findsWidgets);
    expect(find.text('Provider'), findsOneWidget);
    expect(find.text('GoRouter'), findsOneWidget);
  });
}
