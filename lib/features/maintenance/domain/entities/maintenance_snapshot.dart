import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/booking.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inventory_report.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_task.dart';

part 'maintenance_snapshot.freezed.dart';
part 'maintenance_snapshot.g.dart';

@freezed
abstract class MaintenanceSnapshot with _$MaintenanceSnapshot {
  const MaintenanceSnapshot._();

  const factory MaintenanceSnapshot({
    @Default(<Booking>[]) List<Booking> bookings,
    @Default(<InventoryReport>[]) List<InventoryReport> inventoryReports,
    @Default(<Inspection>[]) List<Inspection> inspections,
    @Default(<MaintenanceTask>[]) List<MaintenanceTask> tasks,
    @Default(<Charge>[]) List<Charge> charges,
  }) = _MaintenanceSnapshot;

  factory MaintenanceSnapshot.fromJson(Map<String, Object?> json) =>
      _$MaintenanceSnapshotFromJson(json);

  /// Charges shown on the Open tab: everything the student may still need to
  /// act on or pay, matching the hub mock where an accepted charge stays
  /// visible with its payment banner.
  List<Charge> get activeCharges => charges
      .where((charge) => charge.status != ChargeStatus.resolvedPaid)
      .toList(growable: false);

  /// Charges shown on the History tab: every charge that is no longer
  /// outstanding, most recent decision first, including the contest reason.
  List<Charge> get historyCharges {
    final history = charges
        .where((charge) => charge.status != ChargeStatus.outstanding)
        .toList();
    history.sort(
      (left, right) => _transitionDate(right).compareTo(_transitionDate(left)),
    );
    return List.unmodifiable(history);
  }

  Charge? findChargeById(String id) {
    for (final charge in charges) {
      if (charge.id == id) return charge;
    }
    return null;
  }

  Booking? findBookingById(String id) {
    for (final booking in bookings) {
      if (booking.id == id) return booking;
    }
    return null;
  }

  Inspection? findInspectionById(String id) {
    for (final inspection in inspections) {
      if (inspection.id == id) return inspection;
    }
    return null;
  }

  static DateTime _transitionDate(Charge charge) =>
      charge.transitionedAt ?? charge.raisedAt;
}
