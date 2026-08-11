import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';

import '../helpers/fake_maintenance_repository.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('opens a charge from its deep link', (tester) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Charge'), findsOneWidget);
    expect(find.text('Wardrobe'), findsOneWidget);
  });

  testWidgets('shows the not-found screen for an unknown charge', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(repository: repository, initialLocation: '/charges/missing'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Charge not found'), findsOneWidget);
    expect(find.text('Back to Maintenance'), findsOneWidget);
  });

  testWidgets('shows the not-found screen for an unknown contest URL', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/missing/contest',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Charge not found'), findsOneWidget);
    expect(find.text('Back to Maintenance'), findsOneWidget);
    expect(find.bySemanticsLabel('Reason'), findsNothing);
  });

  testWidgets('redirects a non-eligible direct contest URL to charge details', (
    tester,
  ) async {
    final snapshot = buildTestSnapshot();
    final accepted = snapshot
        .findChargeById('charge-001')!
        .copyWith(
          status: ChargeStatus.accepted,
          transitionedAt: DateTime.utc(2026, 8, 10, 12),
          transitionSource: TransitionSource.student,
        );
    final repository = FakeMaintenanceRepository(
      snapshot: snapshot.copyWith(charges: [accepted, snapshot.charges.last]),
    );
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/charges/charge-001/contest',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Charge'), findsOneWidget);
    expect(find.text('Wardrobe'), findsOneWidget);
    expect(find.bySemanticsLabel('Reason'), findsNothing);
    expect(find.widgetWithText(OutlinedButton, 'Contest'), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Accept'), findsNothing);
  });

  testWidgets('renders exactly four bottom navigation destinations', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationDestination), findsNWidgets(4));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Book'), findsOneWidget);
    expect(find.text('Maintenance'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
  });

  testWidgets('constrains content on a wide viewport', (tester) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    final size = tester.getSize(find.byKey(const Key('responsive-content')));
    expect(size.width, lessThanOrEqualTo(1180));
  });
}
