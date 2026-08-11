import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kinetic_charges/app/router.dart';
import 'package:kinetic_charges/app/theme/app_theme.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/features/maintenance/application/maintenance/maintenance_bloc.dart';
import 'package:kinetic_charges/features/maintenance/data/analytics/in_memory_analytics_service.dart';
import 'package:kinetic_charges/features/maintenance/data/dto/maintenance_fixture_dto.dart';
import 'package:kinetic_charges/features/maintenance/data/persistence/charge_action_store.dart';
import 'package:kinetic_charges/features/maintenance/data/repositories/fixture_maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/charge_lifecycle_service.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class KineticChargesApp extends StatefulWidget {
  const KineticChargesApp({
    super.key,
    this.repository,
    this.initialLocation = '/maintenance',
    this.themeMode = ThemeMode.system,
    this.analytics,
    this.clock,
  });

  final MaintenanceRepository? repository;
  final String initialLocation;
  final ThemeMode themeMode;
  final AnalyticsService? analytics;
  final AppClock? clock;

  @override
  State<KineticChargesApp> createState() => _KineticChargesAppState();
}

class _KineticChargesAppState extends State<KineticChargesApp> {
  late final MaintenanceRepository _repository;
  late final AnalyticsService _analytics;
  late final AppClock _clock;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _analytics = widget.analytics ?? InMemoryAnalyticsService();
    _clock = widget.clock ?? const SystemClock();
    _repository =
        widget.repository ??
        FixtureMaintenanceRepository(
          fixtureLoader: const AssetMaintenanceFixtureLoader(),
          actionStore: const SharedPreferencesChargeActionStore(),
          lifecycle: const ChargeLifecycleService(),
          clock: _clock,
          // Tunable from the command line, e.g.
          // flutter run --dart-define=MOCK_LATENCY_MS=1500 \
          //   --dart-define=SIMULATE_COMMAND_FAILURE=true
          latency: const Duration(
            milliseconds: int.fromEnvironment(
              'MOCK_LATENCY_MS',
              defaultValue: 320,
            ),
          ),
          failNextCommand: const bool.fromEnvironment(
            'SIMULATE_COMMAND_FAILURE',
          ),
        );
    _router = createAppRouter(
      repository: _repository,
      analytics: _analytics,
      clock: _clock,
      initialLocation: widget.initialLocation,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MaintenanceRepository>.value(value: _repository),
        RepositoryProvider<AnalyticsService>.value(value: _analytics),
        RepositoryProvider<AppClock>.value(value: _clock),
      ],
      child: BlocProvider(
        create: (_) =>
            MaintenanceBloc(_repository)..add(const MaintenanceStarted()),
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: widget.themeMode,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: _router,
        ),
      ),
    );
  }
}
