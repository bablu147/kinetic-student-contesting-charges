import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_snapshot.dart';

abstract interface class MaintenanceRepository {
  Stream<MaintenanceSnapshot> watchSnapshot();

  Future<MaintenanceSnapshot> load();

  Future<Charge> getCharge(String chargeId);

  Future<Charge> acceptCharge(String chargeId);

  Future<Charge> contestCharge(String chargeId, String reason);
}
