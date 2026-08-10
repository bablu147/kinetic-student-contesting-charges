import 'package:flutter/material.dart';
import 'package:kinetic_charges/app/app.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';

Widget buildTestApp({
  required MaintenanceRepository repository,
  String initialLocation = '/maintenance',
  ThemeMode themeMode = ThemeMode.light,
  AnalyticsService? analytics,
}) {
  return KineticChargesApp(
    repository: repository,
    initialLocation: initialLocation,
    themeMode: themeMode,
    analytics: analytics,
  );
}
