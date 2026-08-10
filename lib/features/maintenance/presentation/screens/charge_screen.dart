import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/application/charge/charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/not_found_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class ChargeScreen extends StatelessWidget {
  const ChargeScreen({required this.chargeId, super.key});

  final String chargeId;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocBuilder<ChargeCubit, ChargeState>(
      builder: (context, state) {
        if (state.failure is ChargeNotFoundFailure) {
          return const NotFoundScreen(kind: NotFoundKind.charge);
        }
        return MaintenanceShell(
          title: localizations.chargeTitle,
          showBack: true,
          child: switch (state.status) {
            ChargeViewStatus.initial || ChargeViewStatus.loading =>
              const Center(child: CircularProgressIndicator()),
            ChargeViewStatus.failure => Text(localizations.chargeLoadFailure),
            _ => Text(
              state.charge?.item ?? localizations.chargeLoadFailure,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          },
        );
      },
    );
  }
}
