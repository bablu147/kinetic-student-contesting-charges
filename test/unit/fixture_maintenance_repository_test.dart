import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/data/dto/maintenance_fixture_dto.dart';
import 'package:kinetic_charges/features/maintenance/data/persistence/charge_action_store.dart';
import 'package:kinetic_charges/features/maintenance/data/repositories/fixture_maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/booking.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inventory_report.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_snapshot.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_task.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/charge_lifecycle_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AssetMaintenanceFixtureLoader', () {
    test('decodes the bundled fixture into complete domain data', () async {
      final snapshot = await const AssetMaintenanceFixtureLoader().load();

      expect(snapshot.bookings, hasLength(2));
      expect(snapshot.inspections, hasLength(2));
      expect(snapshot.tasks, hasLength(2));
      expect(snapshot.charges, hasLength(3));
      expect(snapshot.findChargeById('charge-001')?.item, 'Wardrobe');
    });
  });

  group('FixtureMaintenanceRepository', () {
    test('loads fixture data and exposes active and history charges', () async {
      final repository = buildRepository();

      final snapshot = await repository.load();

      expect(snapshot.bookings, hasLength(2));
      expect(snapshot.activeCharges.map((charge) => charge.id), ['charge-001']);
      expect(snapshot.historyCharges.map((charge) => charge.id), [
        'charge-003',
        'charge-002',
      ]);
    });

    test(
      'applies a persisted contest override before publishing data',
      () async {
        final store = MemoryChargeActionStore({
          'charge-001': PersistedChargeAction(
            chargeId: 'charge-001',
            status: ChargeStatus.contested,
            reason: 'The damage was present before my arrival.',
            transitionedAt: DateTime.utc(2026, 8, 5),
            transitionSource: TransitionSource.student,
          ),
        });
        final repository = buildRepository(store: store);

        final snapshot = await repository.load();
        final charge = snapshot.findChargeById('charge-001');

        expect(charge?.status, ChargeStatus.contested);
        expect(
          charge?.contestReason,
          'The damage was present before my arrival.',
        );
        expect(snapshot.activeCharges.single.status, ChargeStatus.contested);
      },
    );

    test(
      'automatically accepts and persists a charge at its deadline',
      () async {
        final store = MemoryChargeActionStore();
        final repository = buildRepository(
          store: store,
          clock: FixedClock(DateTime.utc(2026, 8, 24)),
        );

        final snapshot = await repository.load();
        final stored = await store.read('charge-001');

        expect(
          snapshot.findChargeById('charge-001')?.status,
          ChargeStatus.accepted,
        );
        expect(stored?.status, ChargeStatus.accepted);
        expect(stored?.transitionSource, TransitionSource.deadline);
      },
    );

    for (final scenario in <String, DateTime>{
      'exactly at': DateTime.utc(2026, 8, 24),
      'after': DateTime.utc(2026, 8, 24, 0, 0, 1),
    }.entries) {
      test('rejects a contest ${scenario.key} the deadline and persists the '
          'deadline transition', () async {
        final store = MemoryChargeActionStore();
        final clock = MutableClock(DateTime.utc(2026, 8, 23, 23, 59, 59));
        final repository = buildRepository(store: store, clock: clock);
        await repository.load();
        final published = <MaintenanceSnapshot>[];
        final subscription = repository.watchSnapshot().listen(published.add);
        await Future<void>.delayed(Duration.zero);

        clock.value = scenario.value;
        await expectLater(
          repository.contestCharge(
            'charge-001',
            'The wardrobe was damaged before my arrival.',
          ),
          throwsA(
            isA<InvalidChargeTransition>()
                .having(
                  (failure) => failure.from,
                  'source state',
                  ChargeStatus.accepted,
                )
                .having(
                  (failure) => failure.attemptedAction,
                  'attempted action',
                  'contest',
                ),
          ),
        );
        await Future<void>.delayed(Duration.zero);

        final stored = await store.read('charge-001');
        expect(stored?.status, ChargeStatus.accepted);
        expect(stored?.transitionSource, TransitionSource.deadline);
        expect(stored?.transitionedAt, scenario.value);
        expect(
          published.last.findChargeById('charge-001')?.status,
          ChargeStatus.accepted,
        );
        expect(
          published.last.findChargeById('charge-001')?.transitionSource,
          TransitionSource.deadline,
        );
        await subscription.cancel();
      });
    }

    test('persists a contest and publishes one updated snapshot', () async {
      final store = MemoryChargeActionStore();
      final repository = buildRepository(store: store);
      await repository.load();
      final published = <MaintenanceSnapshot>[];
      final subscription = repository.watchSnapshot().listen(published.add);
      await Future<void>.delayed(Duration.zero);

      final updated = await repository.contestCharge(
        'charge-001',
        'The wardrobe was damaged before my arrival.',
      );
      await Future<void>.delayed(Duration.zero);

      expect(updated.status, ChargeStatus.contested);
      expect(
        (await store.read('charge-001'))?.reason,
        'The wardrobe was damaged before my arrival.',
      );
      expect(
        published.last.findChargeById('charge-001')?.status,
        ChargeStatus.contested,
      );
      await subscription.cancel();
    });

    test('accepts a charge and survives a new repository instance', () async {
      final store = MemoryChargeActionStore();
      final first = buildRepository(store: store);
      await first.load();

      await first.acceptCharge('charge-001');
      final second = buildRepository(store: store);
      final reloaded = await second.load();

      expect(
        reloaded.findChargeById('charge-001')?.status,
        ChargeStatus.accepted,
      );
    });

    test('throws a typed failure for an unknown charge', () async {
      final repository = buildRepository();
      await repository.load();

      expect(
        () => repository.getCharge('missing'),
        throwsA(
          isA<ChargeNotFoundFailure>().having(
            (failure) => failure.chargeId,
            'charge id',
            'missing',
          ),
        ),
      );
    });

    test(
      'uses configured latency without coupling tests to real time',
      () async {
        final recordedDelays = <Duration>[];
        final repository = buildRepository(
          latency: const Duration(milliseconds: 450),
          delay: (duration) async => recordedDelays.add(duration),
        );

        await repository.load();

        expect(recordedDelays, [const Duration(milliseconds: 450)]);
      },
    );

    test(
      'fails one configured command without changing persisted state',
      () async {
        final store = MemoryChargeActionStore();
        final repository = buildRepository(store: store, failNextCommand: true);
        await repository.load();

        await expectLater(
          repository.acceptCharge('charge-001'),
          throwsA(isA<SimulatedNetworkFailure>()),
        );
        expect(await store.read('charge-001'), isNull);

        final accepted = await repository.acceptCharge('charge-001');
        expect(accepted.status, ChargeStatus.accepted);
      },
    );
  });
}

FixtureMaintenanceRepository buildRepository({
  MemoryChargeActionStore? store,
  AppClock? clock,
  Duration latency = Duration.zero,
  Future<void> Function(Duration)? delay,
  bool failNextCommand = false,
}) {
  return FixtureMaintenanceRepository(
    fixtureLoader: MemoryFixtureLoader(buildSnapshot()),
    actionStore: store ?? MemoryChargeActionStore(),
    lifecycle: const ChargeLifecycleService(),
    clock: clock ?? FixedClock(DateTime.utc(2026, 8, 10)),
    latency: latency,
    delay: delay,
    failNextCommand: failNextCommand,
  );
}

MaintenanceSnapshot buildSnapshot() {
  return MaintenanceSnapshot(
    bookings: [
      Booking(
        id: 'booking-001',
        propertyCode: 'OVA111',
        propertyName: 'Oceanview',
        room: 'Ensuite',
        startsOn: DateTime.utc(2026, 9, 1),
        endsOn: DateTime.utc(2027, 6, 30),
      ),
      Booking(
        id: 'booking-002',
        propertyCode: 'OVAK1',
        propertyName: 'Oceanview',
        room: 'Studio',
        startsOn: DateTime.utc(2025, 9, 1),
        endsOn: DateTime.utc(2026, 6, 30),
      ),
    ],
    inventoryReports: [
      InventoryReport(
        id: 'inventory-001',
        bookingId: 'booking-001',
        title: 'My Inventory',
        completedOn: DateTime.utc(2026, 8, 2),
      ),
    ],
    inspections: [
      Inspection(
        id: 'inspection-001',
        bookingId: 'booking-001',
        type: InspectionType.preArrival,
        inspectedOn: DateTime.utc(2026, 7, 25),
      ),
    ],
    tasks: [
      MaintenanceTask(
        id: 'TCK57',
        bookingId: 'booking-001',
        category: 'Wardrobe',
        notes: 'Doors are hanging off.',
        location: 'Oceanview > Apartment 2 > OVA111',
        raisedOn: DateTime.utc(2026, 8, 1),
        status: MaintenanceTaskStatus.newTask,
      ),
    ],
    charges: [
      Charge(
        id: 'charge-001',
        bookingId: 'booking-001',
        inspectionId: 'inspection-001',
        type: ChargeType.replace,
        item: 'Wardrobe',
        notes: 'Doors are hanging off.',
        amountMinor: 2500,
        currencyCode: 'GBP',
        raisedAt: DateTime.utc(2026, 7, 25),
        status: ChargeStatus.outstanding,
      ),
      Charge(
        id: 'charge-002',
        bookingId: 'booking-002',
        type: ChargeType.clean,
        item: 'Carpet',
        notes: 'Deep clean required.',
        amountMinor: 4000,
        currencyCode: 'GBP',
        raisedAt: DateTime.utc(2026, 6, 1),
        status: ChargeStatus.resolvedPaid,
        transitionedAt: DateTime.utc(2026, 6, 15),
        transitionSource: TransitionSource.operator,
      ),
      Charge(
        id: 'charge-003',
        bookingId: 'booking-002',
        type: ChargeType.repair,
        item: 'Desk chair',
        notes: 'Broken wheel.',
        amountMinor: 3000,
        currencyCode: 'GBP',
        raisedAt: DateTime.utc(2026, 7, 2),
        status: ChargeStatus.resolvedPaid,
        transitionedAt: DateTime.utc(2026, 7, 20),
        transitionSource: TransitionSource.operator,
      ),
    ],
  );
}

final class MemoryFixtureLoader implements MaintenanceFixtureLoader {
  const MemoryFixtureLoader(this.snapshot);

  final MaintenanceSnapshot snapshot;

  @override
  Future<MaintenanceSnapshot> load() async => snapshot;
}

final class MutableClock implements AppClock {
  MutableClock(this.value);

  DateTime value;

  @override
  DateTime now() => value;
}

final class MemoryChargeActionStore implements ChargeActionStore {
  MemoryChargeActionStore([Map<String, PersistedChargeAction>? initial])
    : _actions = {...?initial};

  final Map<String, PersistedChargeAction> _actions;

  @override
  Future<Map<String, PersistedChargeAction>> readAll() async =>
      Map.unmodifiable(_actions);

  @override
  Future<PersistedChargeAction?> read(String chargeId) async =>
      _actions[chargeId];

  @override
  Future<void> write(PersistedChargeAction action) async {
    _actions[action.chargeId] = action;
  }
}
