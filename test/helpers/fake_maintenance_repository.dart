import 'dart:async';

import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/booking.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inventory_report.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_snapshot.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_task.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/charge_lifecycle_service.dart';

final class FakeMaintenanceRepository implements MaintenanceRepository {
  FakeMaintenanceRepository({
    MaintenanceSnapshot? snapshot,
    this.loadFailure = false,
    this.commandFailure = false,
    this.contestCommandGate,
  }) : _snapshot = snapshot ?? buildTestSnapshot();

  final bool loadFailure;
  bool commandFailure;
  final Completer<void>? contestCommandGate;
  Object? nextLoadError;
  int loadCallCount = 0;
  int acceptCommandCount = 0;
  int contestCommandCount = 0;
  String? lastContestReason;

  final _controller = StreamController<MaintenanceSnapshot>.broadcast();
  final _lifecycle = const ChargeLifecycleService();
  MaintenanceSnapshot _snapshot;

  MaintenanceSnapshot get snapshot => _snapshot;

  @override
  Stream<MaintenanceSnapshot> watchSnapshot() async* {
    yield _snapshot;
    yield* _controller.stream;
  }

  @override
  Future<MaintenanceSnapshot> load() async {
    loadCallCount += 1;
    final error = nextLoadError;
    nextLoadError = null;
    if (error != null) throw error;
    if (loadFailure) throw const SimulatedNetworkFailure();
    return _snapshot;
  }

  @override
  Future<Charge> getCharge(String chargeId) async {
    final charge = _snapshot.findChargeById(chargeId);
    if (charge == null) throw ChargeNotFoundFailure(chargeId);
    return charge;
  }

  @override
  Future<Charge> acceptCharge(String chargeId) async {
    acceptCommandCount += 1;
    if (commandFailure) throw const SimulatedNetworkFailure();
    final updated = _lifecycle.accept(
      await getCharge(chargeId),
      at: DateTime.utc(2026, 8, 10, 12),
      source: TransitionSource.student,
    );
    emitSnapshot(_replace(updated));
    return updated;
  }

  @override
  Future<Charge> contestCharge(String chargeId, String reason) async {
    contestCommandCount += 1;
    lastContestReason = reason;
    await contestCommandGate?.future;
    if (commandFailure) throw const SimulatedNetworkFailure();
    final updated = _lifecycle.contest(
      await getCharge(chargeId),
      reason: reason,
      at: DateTime.utc(2026, 8, 10, 12),
    );
    emitSnapshot(_replace(updated));
    return updated;
  }

  void emitSnapshot(MaintenanceSnapshot snapshot) {
    _snapshot = snapshot;
    _controller.add(snapshot);
  }

  Future<void> dispose() => _controller.close();

  MaintenanceSnapshot _replace(Charge updated) {
    return _snapshot.copyWith(
      charges: _snapshot.charges
          .map((charge) => charge.id == updated.id ? updated : charge)
          .toList(growable: false),
    );
  }
}

MaintenanceSnapshot buildTestSnapshot() {
  return MaintenanceSnapshot(
    bookings: [
      Booking(
        id: 'booking-001',
        propertyCode: 'OVA111',
        propertyName: 'Oceanview - Apartment 2',
        room: 'Ensuite',
        startsOn: DateTime.utc(2026, 9, 1),
        endsOn: DateTime.utc(2027, 6, 30),
      ),
      Booking(
        id: 'booking-002',
        propertyCode: 'OVAK1',
        propertyName: 'Oceanview - Apartment 1',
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
        generalNotes: [
          InspectionNote(
            notedOn: DateTime.utc(2026, 7, 25),
            text: 'This room needs to be cleaned.',
          ),
        ],
        itemActions: const [
          InspectionItemAction(
            id: 'action-001',
            item: 'Wardrobe',
            notes: 'Doors are hanging off.',
            location: 'Oceanview > Apartment 2 > OVA111',
            evidenceAssetPath: 'assets/images/wardrobe_1.webp',
            chargeId: 'charge-001',
          ),
        ],
        itemUpdates: const [
          InspectionItemUpdate(
            id: 'update-001',
            item: 'Bed',
            conditionNote: 'No visible signs of damage.',
          ),
        ],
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
        evidenceAssetPaths: const [
          'assets/images/wardrobe_1.webp',
          'assets/images/wardrobe_2.webp',
        ],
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
    ],
  );
}
