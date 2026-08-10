import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/app/app.dart';

import 'helpers/fake_maintenance_repository.dart';

void main() {
  testWidgets('renders the localized maintenance entry point', (tester) async {
    final repository = FakeMaintenanceRepository();
    addTearDown(repository.dispose);

    await tester.pumpWidget(KineticChargesApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.text('Maintenance Hub'), findsOneWidget);
  });
}
