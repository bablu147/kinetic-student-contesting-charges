import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';

import '../helpers/fake_maintenance_repository.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('renders the complete outstanding Maintenance Hub', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.text('Inventory'), findsOneWidget);
    expect(find.text('Inspections'), findsOneWidget);
    expect(find.text('Open Tasks'), findsOneWidget);
    expect(find.text('Outstanding'), findsOneWidget);
    expect(find.text('£25.00'), findsOneWidget);
    expect(find.text('Raise Task'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the green banner with a Pay action after acceptance', (
    tester,
  ) async {
    final base = buildTestSnapshot();
    final charge = base
        .findChargeById('charge-001')!
        .copyWith(
          status: ChargeStatus.accepted,
          transitionedAt: DateTime.utc(2026, 8, 10),
          transitionSource: TransitionSource.student,
        );
    final repository = FakeMaintenanceRepository(
      snapshot: base.copyWith(charges: [charge, base.charges.last]),
    );
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.text('Accepted'), findsOneWidget);
    expect(find.textContaining('Thank you for accepting'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Pay'), findsOneWidget);
  });

  testWidgets('renders contested confirmation and saved reason', (
    tester,
  ) async {
    final base = buildTestSnapshot();
    final charge = base
        .findChargeById('charge-001')!
        .copyWith(
          status: ChargeStatus.contested,
          contestReason: 'The damage was present before my arrival.',
          transitionedAt: DateTime.utc(2026, 8, 10),
          transitionSource: TransitionSource.student,
        );
    final repository = FakeMaintenanceRepository(
      snapshot: base.copyWith(charges: [charge, base.charges.last]),
    );
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.text('Contested'), findsOneWidget);
    expect(
      find.textContaining('We will review it and get back to you'),
      findsOneWidget,
    );
    expect(
      find.text('The damage was present before my arrival.'),
      findsOneWidget,
    );

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();

    expect(find.text('Contested'), findsOneWidget);
    expect(
      find.text('The damage was present before my arrival.'),
      findsOneWidget,
    );
  });

  testWidgets('banner prefers an outstanding charge over a decided one', (
    tester,
  ) async {
    final base = buildTestSnapshot();
    final decided = base
        .findChargeById('charge-001')!
        .copyWith(
          status: ChargeStatus.accepted,
          transitionedAt: DateTime.utc(2026, 8, 10),
          transitionSource: TransitionSource.student,
        );
    final outstanding = decided.copyWith(
      id: 'charge-004',
      item: 'Desk',
      status: ChargeStatus.outstanding,
      transitionedAt: null,
      transitionSource: null,
    );
    final repository = FakeMaintenanceRepository(
      snapshot: base.copyWith(
        charges: [decided, outstanding, base.charges.last],
      ),
    );
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Please review and pay this by'),
      findsOneWidget,
    );
    expect(find.widgetWithText(TextButton, 'View'), findsOneWidget);
  });

  testWidgets('switches booking and shows resolved charges in History', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('No charge history for this booking'), findsOneWidget);

    await tester.tap(find.byKey(const Key('booking-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('OVAK1').last);
    await tester.pumpAndSettle();

    expect(find.text('Carpet'), findsOneWidget);
    expect(find.text('Resolved / Paid'), findsOneWidget);
  });

  testWidgets('opens a charge from the card', (tester) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    final chargeCard = find.byKey(const Key('charge-card-charge-001'));
    await tester.ensureVisible(chargeCard);
    await tester.pumpAndSettle();
    await tester.tap(chargeCard);
    await tester.pumpAndSettle();

    expect(find.text('Charge'), findsOneWidget);
    expect(find.text('Wardrobe'), findsOneWidget);
  });

  testWidgets('shows a recoverable load failure', (tester) async {
    final repository = FakeMaintenanceRepository(loadFailure: true);
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    expect(
      find.text('Maintenance information could not be loaded.'),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('uses two columns on a wide viewport without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(buildTestApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('hub-desktop-columns')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
