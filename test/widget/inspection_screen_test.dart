import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';

import '../helpers/fake_maintenance_repository.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('renders inspection sections in the required order', (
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
        initialLocation: '/maintenance/inspections/inspection-001',
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Pre-Arrival Inspection - OVA111 (Ensuite)'),
      findsOneWidget,
    );
    expect(find.text('Outstanding Charges'), findsOneWidget);
    expect(find.text('General'), findsOneWidget);
    expect(find.text('Item Actions'), findsOneWidget);
    expect(find.text('Item Updates'), findsOneWidget);
    expect(find.text('Jul 25, 2026'), findsWidgets);
    expect(find.text('This room needs to be cleaned.'), findsOneWidget);
    expect(find.bySemanticsLabel('Evidence for Wardrobe'), findsOneWidget);
    expect(find.text('No action required'), findsOneWidget);
    expect(find.text('No visible signs of damage.'), findsOneWidget);

    final sectionTops = [
      'Outstanding Charges',
      'General',
      'Item Actions',
      'Item Updates',
    ].map((label) => tester.getTopLeft(find.text(label)).dy).toList();
    expect(sectionTops, orderedEquals([...sectionTops]..sort()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('opens the related charge from the entire action card', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/maintenance/inspections/inspection-001',
      ),
    );
    await tester.pumpAndSettle();

    final actionCard = find.byKey(const Key('inspection-action-action-001'));
    await tester.ensureVisible(actionCard);
    await tester.pumpAndSettle();
    await tester.tap(actionCard);
    await tester.pumpAndSettle();

    expect(find.text('Charge'), findsOneWidget);
    expect(find.text('Wardrobe'), findsOneWidget);
  });

  testWidgets('labels broken and missing inspection evidence placeholders', (
    tester,
  ) async {
    final snapshot = buildTestSnapshot();
    final inspection = snapshot.inspections.first;
    final action = inspection.itemActions.first;
    final repository = FakeMaintenanceRepository(
      snapshot: snapshot.copyWith(
        inspections: [
          inspection.copyWith(
            itemActions: [
              action.copyWith(
                id: 'broken-evidence',
                evidenceAssetPath: 'assets/images/missing-inspection.webp',
              ),
              action.copyWith(
                id: 'missing-evidence',
                item: 'Desk',
                evidenceAssetPath: null,
                chargeId: null,
              ),
            ],
          ),
        ],
      ),
    );
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/maintenance/inspections/inspection-001',
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.bySemanticsLabel('Evidence for Wardrobe is unavailable'),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel('No evidence image was provided for Desk'),
      findsOneWidget,
    );
  });

  testWidgets('shows the not-found screen for an unknown inspection', (
    tester,
  ) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/maintenance/inspections/missing',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Inspection not found'), findsOneWidget);
    expect(
      find.text('This item may have moved or is no longer available.'),
      findsOneWidget,
    );
    expect(find.text('Back to Maintenance'), findsOneWidget);
  });

  testWidgets('wraps long inspection content at narrow and wide sizes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    const longNote =
        'The wardrobe doors were already loose when the room was inspected, '
        'and this deliberately long note must wrap without causing horizontal overflow.';
    final base = buildTestSnapshot();
    final inspection = base.inspections.first.copyWith(
      generalNotes: [
        InspectionNote(notedOn: DateTime.utc(2026, 7, 25), text: longNote),
      ],
    );
    final repository = FakeMaintenanceRepository(
      snapshot: base.copyWith(inspections: [inspection]),
    );
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(
        repository: repository,
        initialLocation: '/maintenance/inspections/inspection-001',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(longNote), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(1440, 1000);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inspection-desktop-content')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
