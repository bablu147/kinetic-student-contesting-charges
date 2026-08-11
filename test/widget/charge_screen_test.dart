import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/data/analytics/in_memory_analytics_service.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/evidence_viewer.dart';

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
    expect(find.text('Type'), findsOneWidget);
    expect(find.text('Replace'), findsOneWidget);
    expect(find.text('Notes'), findsOneWidget);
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
      analytics.events.map((event) => event.type.name),
      contains('evidenceOpened'),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Evidence image 2 of 2'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Close evidence viewer'), findsNothing);
  });

  testWidgets(
    'labels unavailable evidence in the rail and full-screen viewer',
    (tester) async {
      final snapshot = buildTestSnapshot();
      final charge = snapshot
          .findChargeById('charge-001')!
          .copyWith(
            evidenceAssetPaths: const ['assets/images/missing-evidence.webp'],
          );
      final repository = FakeMaintenanceRepository(
        snapshot: snapshot.copyWith(charges: [charge, snapshot.charges.last]),
      );
      addTearDown(repository.dispose);

      await tester.pumpWidget(
        buildTestApp(
          repository: repository,
          initialLocation: '/charges/charge-001',
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.bySemanticsLabel('Evidence image 1 of 1 is unavailable'),
        findsOneWidget,
      );

      final evidence = find.bySemanticsLabel('View evidence image 1 of 1');
      await tester.ensureVisible(evidence);
      await tester.pumpAndSettle();
      await tester.tap(evidence);
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(EvidenceViewer),
          matching: find.bySemanticsLabel(
            'Evidence image 1 of 1 is unavailable',
          ),
        ),
        findsOneWidget,
      );
      expect(find.bySemanticsLabel('Close evidence viewer'), findsOneWidget);
    },
  );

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

  for (final scenario in <({ChargeStatus status, String message})>[
    (
      status: ChargeStatus.accepted,
      message: 'This charge is accepted. It has been added to your statement.',
    ),
    (
      status: ChargeStatus.contested,
      message:
          'Your contest has been submitted. The accommodation team will '
          'review it and contact you.',
    ),
    (
      status: ChargeStatus.resolvedPaid,
      message:
          'This charge has been resolved and paid. No further action is '
          'required.',
    ),
  ]) {
    testWidgets(
      'shows the read-only status message for ${scenario.status.name}',
      (tester) async {
        final snapshot = buildTestSnapshot();
        final charge = snapshot
            .findChargeById('charge-001')!
            .copyWith(
              status: scenario.status,
              transitionedAt: DateTime.utc(2026, 8, 10, 12),
              transitionSource: scenario.status == ChargeStatus.resolvedPaid
                  ? TransitionSource.operator
                  : TransitionSource.student,
              contestReason: scenario.status == ChargeStatus.contested
                  ? 'The damage was present before my arrival.'
                  : null,
            );
        final repository = FakeMaintenanceRepository(
          snapshot: snapshot.copyWith(charges: [charge, snapshot.charges.last]),
        );
        addTearDown(repository.dispose);

        await tester.pumpWidget(
          buildTestApp(
            repository: repository,
            initialLocation: '/charges/charge-001',
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text(scenario.message), findsOneWidget);
        expect(
          find.textContaining('Accept or contest this charge'),
          findsNothing,
        );
        expect(find.widgetWithText(OutlinedButton, 'Contest'), findsNothing);
        expect(find.widgetWithText(FilledButton, 'Accept'), findsNothing);
      },
    );
  }
}
