import 'package:flutter/material.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class ContestChargeScreen extends StatelessWidget {
  const ContestChargeScreen({required this.chargeId, super.key});

  final String chargeId;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return MaintenanceShell(
      title: localizations.contestChargeTitle,
      showBack: true,
      child: Text(localizations.contestChargeInstruction),
    );
  }
}
