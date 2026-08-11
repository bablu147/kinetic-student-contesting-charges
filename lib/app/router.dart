import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/features/maintenance/application/charge/charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/application/contest/contest_charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/charge_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/contest_charge_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/inspection_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/maintenance_hub_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/not_found_screen.dart';

GoRouter createAppRouter({
  required MaintenanceRepository repository,
  required AnalyticsService analytics,
  required AppClock clock,
  String initialLocation = '/maintenance',
}) {
  return GoRouter(
    initialLocation: initialLocation,
    errorBuilder: (context, state) =>
        const NotFoundScreen(kind: NotFoundKind.route),
    routes: [
      GoRoute(
        path: '/maintenance',
        builder: (context, state) => const MaintenanceHubScreen(),
      ),
      GoRoute(
        path: '/maintenance/inspections/:inspectionId',
        builder: (context, state) => InspectionScreen(
          inspectionId: state.pathParameters['inspectionId']!,
        ),
      ),
      GoRoute(
        path: '/charges/:chargeId',
        builder: (context, state) => BlocProvider(
          create: (_) => ChargeCubit(
            repository,
            chargeId: state.pathParameters['chargeId']!,
            analytics: analytics,
            clock: clock,
          )..load(),
          child: ChargeScreen(chargeId: state.pathParameters['chargeId']!),
        ),
        routes: [
          GoRoute(
            path: 'contest',
            builder: (context, state) => BlocProvider(
              create: (_) => ContestChargeCubit(
                repository,
                chargeId: state.pathParameters['chargeId']!,
                analytics: analytics,
                clock: clock,
              )..load(),
              child: ContestChargeScreen(
                chargeId: state.pathParameters['chargeId']!,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
