import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_snapshot.dart';

abstract interface class MaintenanceFixtureLoader {
  Future<MaintenanceSnapshot> load();
}

final class AssetMaintenanceFixtureLoader implements MaintenanceFixtureLoader {
  const AssetMaintenanceFixtureLoader({
    this.assetPath = 'assets/fixtures/maintenance.json',
  });

  final String assetPath;

  @override
  Future<MaintenanceSnapshot> load() async {
    final source = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(source) as Map<String, Object?>;
    return MaintenanceSnapshot.fromJson(decoded);
  }
}
