import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_maintenance_repository.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('enables Submit only for a valid trimmed reason', (tester) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001/contest',
      ),
    );
    await tester.pumpAndSettle();

    final reason = find.bySemanticsLabel('Reason');
    final submit = find.widgetWithText(FilledButton, 'Submit');
    expect(reason, findsOneWidget);
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);
    expect(tester.testTextInput.isVisible, isFalse);

    await tester.enterText(reason, 'Too short');
    await tester.pump();
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);

    await tester.enterText(reason, 'The damage was present before I arrived.');
    await tester.pump();
    expect(tester.widget<FilledButton>(submit).onPressed, isNotNull);
  });

  testWidgets('submits a contest and returns to the updated Hub', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001/contest',
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.bySemanticsLabel('Reason'),
      'The damage was present before I arrived.',
    );
    final submit = find.widgetWithText(FilledButton, 'Submit');
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(repository.contestCommandCount, 1);
    expect(find.text('Maintenance Hub'), findsOneWidget);
    expect(find.text('Contested'), findsOneWidget);
    expect(
      find.textContaining('We will review it and get back to you'),
      findsOneWidget,
    );
    expect(
      find.text('The damage was present before I arrived.'),
      findsOneWidget,
    );
  });

  testWidgets('retains the reason after failure and supports retry', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository(commandFailure: true);
    addTearDown(repository.dispose);
    const reasonText = 'My roommate caused this damage.';

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001/contest',
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.bySemanticsLabel('Reason'), reasonText);
    final submit = find.widgetWithText(FilledButton, 'Submit');
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(
      find.text('We could not submit your contest. Your reason is saved.'),
      findsOneWidget,
    );
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      reasonText,
    );
    expect(find.widgetWithText(FilledButton, 'Try again'), findsOneWidget);

    repository.commandFailure = false;
    final retry = find.widgetWithText(FilledButton, 'Try again');
    await tester.ensureVisible(retry);
    await tester.pumpAndSettle();
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(find.text('Contested'), findsOneWidget);
  });

  testWidgets('wraps a 500-character reason at large text scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);
    final longReason = List.filled(500, 'a').join();

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001/contest',
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.bySemanticsLabel('Reason'), longReason);
    await tester.pumpAndSettle();

    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      longReason,
    );
    expect(tester.takeException(), isNull);
  });
}
