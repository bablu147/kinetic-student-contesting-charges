import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kinetic_charges/features/maintenance/application/maintenance/maintenance_bloc.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class MaintenanceHubScreen extends StatelessWidget {
  const MaintenanceHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return MaintenanceShell(
      title: localizations.maintenanceHubTitle,
      showBottomNavigation: true,
      child: BlocBuilder<MaintenanceBloc, MaintenanceState>(
        builder: (context, state) {
          return switch (state.status) {
            ViewStatus.initial || ViewStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            ViewStatus.failure => Center(
              child: Text(localizations.maintenanceLoadFailure),
            ),
            ViewStatus.success => Align(
              alignment: Alignment.topLeft,
              child: Text(
                state.snapshot
                        ?.findBookingById(state.selectedBookingId ?? '')
                        ?.propertyCode ??
                    localizations.noBookingLabel,
              ),
            ),
          };
        },
      ),
    );
  }
}
