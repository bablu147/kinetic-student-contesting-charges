import 'package:flutter/material.dart';
import 'package:kinetic_charges/app/app.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';

Widget buildTestApp({
  required MaintenanceRepository repository,
  String initialLocation = '/maintenance',
  ThemeMode themeMode = ThemeMode.light,
}) {
  return KineticChargesApp(
    repository: repository,
    initialLocation: initialLocation,
    themeMode: themeMode,
  );
}
