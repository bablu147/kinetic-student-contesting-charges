import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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

  testWidgets('renders a safe screen for an unknown charge', (tester) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(
      buildTestApp(repository: repository, initialLocation: '/charges/missing'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Charge not found'), findsOneWidget);
    expect(find.text('Back to Maintenance'), findsOneWidget);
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
