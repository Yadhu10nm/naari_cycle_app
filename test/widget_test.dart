import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:naari_cycle_app/main.dart';
import 'package:naari_cycle_app/services/storage_service.dart';

void main() {
  testWidgets('Naari Cycle renders the app shell', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'user_name': 'Tester',
      'language_code': 'en',
      'last_period_date': '2026-05-01',
      'cycle_length': 28,
    });
    await StorageService.init();

    await tester.pumpWidget(const NaariCycleApp());
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    expect(find.text('Naari Cycle'), findsOneWidget);
  });
}
