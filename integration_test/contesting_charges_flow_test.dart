import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kinetic_charges/app/app.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  });

  testWidgets('contests a charge and keeps the decision after app restart', (
    tester,
  ) async {
    await _pumpFreshApp(tester);

    await tester.tap(find.text('View'));
    await tester.pumpAndSettle();

    final contest = find.widgetWithText(OutlinedButton, 'Contest');
    await tester.ensureVisible(contest);
    await tester.tap(contest);
    await tester.pumpAndSettle();

    tester.testTextInput.register();
    addTearDown(tester.testTextInput.unregister);
    await tester.enterText(
      find.byKey(const Key('contest-reason')),
      'The wardrobe was damaged before my arrival.',
    );
    final submit = find.widgetWithText(FilledButton, 'Submit');
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.text('Maintenance Hub'), findsOneWidget);
    expect(find.text('Contested'), findsOneWidget);
    expect(
      find.textContaining('We will review it and get back to you'),
      findsOneWidget,
    );
    expect(
      find.text('The wardrobe was damaged before my arrival.'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await _pumpFreshApp(tester);

    expect(find.text('Contested'), findsOneWidget);
    expect(
      find.text('The wardrobe was damaged before my arrival.'),
      findsOneWidget,
    );
  });

  testWidgets('accepts a charge and shows payment status on the Hub', (
    tester,
  ) async {
    await _pumpFreshApp(tester);

    await tester.tap(find.text('View'));
    await tester.pumpAndSettle();

    final accept = find.widgetWithText(FilledButton, 'Accept');
    await tester.ensureVisible(accept);
    await tester.tap(accept);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Accept charge'));
    await tester.pumpAndSettle();

    expect(find.text('Accepted'), findsOneWidget);
    expect(find.textContaining('statement to pay'), findsOneWidget);
  });
}

Future<void> _pumpFreshApp(WidgetTester tester) async {
  await tester.pumpWidget(
    KineticChargesApp(
      key: UniqueKey(),
      clock: FixedClock(DateTime.utc(2026, 8, 10, 12)),
      themeMode: ThemeMode.light,
    ),
  );
  await tester.pumpAndSettle();
}
