import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/data/persistence/charge_action_store.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SharedPreferencesChargeActionStore', () {
    const store = SharedPreferencesChargeActionStore();
    final action = PersistedChargeAction(
      chargeId: 'charge-001',
      status: ChargeStatus.contested,
      reason: 'The damage was present before my arrival.',
      transitionedAt: DateTime.utc(2026, 8, 10, 12),
      transitionSource: TransitionSource.student,
    );

    test('round trips a written action through readAll', () async {
      SharedPreferences.setMockInitialValues({});

      await store.write(action);
      final actions = await store.readAll();

      final stored = actions['charge-001']!;
      expect(stored.status, ChargeStatus.contested);
      expect(stored.reason, 'The damage was present before my arrival.');
      expect(stored.transitionedAt, DateTime.utc(2026, 8, 10, 12));
      expect(stored.transitionSource, TransitionSource.student);
    });

    test('ignores keys that are not charge actions', () async {
      SharedPreferences.setMockInitialValues({
        'unrelated_setting': 'value',
        'charge_action_charge-001': jsonEncode(action.toJson()),
      });

      final actions = await store.readAll();

      expect(actions.keys, ['charge-001']);
    });

    test('skips unreadable and unsupported-version entries', () async {
      SharedPreferences.setMockInitialValues({
        'charge_action_charge-001': jsonEncode(action.toJson()),
        'charge_action_charge-002': 'not json at all',
        'charge_action_charge-003': jsonEncode({
          ...action.toJson(),
          'chargeId': 'charge-003',
          'version': 99,
        }),
      });

      final actions = await store.readAll();

      expect(actions.keys, ['charge-001']);
    });
  });
}
