import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/app/app.dart';

void main() {
  testWidgets('renders the localized maintenance entry point', (tester) async {
    await tester.pumpWidget(const KineticChargesApp());

    expect(find.text('Maintenance Hub'), findsOneWidget);
  });
}
