import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/data/analytics/analytics_service.dart';

import '../helpers/fake_maintenance_repository.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('renders charge details, actions, deadline, and evidence', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Item'), findsOneWidget);
    expect(find.text('Wardrobe'), findsOneWidget);
    expect(find.text('Action'), findsOneWidget);
    expect(find.text('Replace'), findsOneWidget);
    expect(find.text('Amount'), findsOneWidget);
    expect(find.text('£25.00'), findsOneWidget);
    expect(find.textContaining('Aug 24, 2026'), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Contest'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Accept'), findsOneWidget);
    expect(find.bySemanticsLabel('View evidence image 1 of 2'), findsOneWidget);
    expect(find.bySemanticsLabel('View evidence image 2 of 2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('opens, advances, and closes the evidence viewer', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    final analytics = InMemoryAnalyticsService();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001',
        analytics: analytics,
      ),
    );
    await tester.pumpAndSettle();

    final firstEvidence = find.bySemanticsLabel('View evidence image 1 of 2');
    await tester.ensureVisible(firstEvidence);
    await tester.pumpAndSettle();
    await tester.tap(firstEvidence);
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Close evidence viewer'), findsOneWidget);
    expect(find.bySemanticsLabel('Evidence image 1 of 2'), findsOneWidget);
    expect(
      analytics.events.map((event) => event.name),
      contains('evidenceOpened'),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Evidence image 2 of 2'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Close evidence viewer'), findsNothing);
  });

  testWidgets('opens the contest route', (tester) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001',
      ),
    );
    await tester.pumpAndSettle();

    final contest = find.widgetWithText(OutlinedButton, 'Contest');
    await tester.ensureVisible(contest);
    await tester.tap(contest);
    await tester.pumpAndSettle();

    expect(find.text('Contest Charge'), findsOneWidget);
  });

  testWidgets('confirms acceptance once and returns to the updated Hub', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001',
      ),
    );
    await tester.pumpAndSettle();

    final accept = find.widgetWithText(FilledButton, 'Accept');
    await tester.ensureVisible(accept);
    await tester.tap(accept);
    await tester.pumpAndSettle();

    expect(find.text('Accept this charge?'), findsOneWidget);
    expect(find.textContaining('cannot be undone'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Accept charge'));
    await tester.pumpAndSettle();

    expect(repository.acceptCommandCount, 1);
    expect(find.text('Maintenance Hub'), findsOneWidget);
    expect(find.text('Accepted'), findsOneWidget);
    expect(find.textContaining('statement to pay'), findsOneWidget);
  });

  testWidgets('uses a stable two-column detail layout on desktop', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('charge-desktop-content')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
