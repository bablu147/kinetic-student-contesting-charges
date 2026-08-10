import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kinetic_charges/features/maintenance/application/maintenance/maintenance_bloc.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/not_found_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class InspectionScreen extends StatelessWidget {
  const InspectionScreen({required this.inspectionId, super.key});

  final String inspectionId;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocBuilder<MaintenanceBloc, MaintenanceState>(
      builder: (context, state) {
        if (state.status != ViewStatus.success) {
          return MaintenanceShell(
            title: localizations.inspectionTitle,
            showBack: true,
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        final inspection = state.snapshot?.findInspectionById(inspectionId);
        final booking = inspection == null
            ? null
            : state.snapshot?.findBookingById(inspection.bookingId);
        if (inspection == null || booking == null) {
          return const NotFoundScreen(kind: NotFoundKind.inspection);
        }
        final type = inspection.type == InspectionType.preArrival
            ? localizations.preArrivalLabel
            : localizations.postArrivalLabel;
        final title = localizations.inspectionScreenTitle(
          type,
          booking.propertyCode,
          booking.room,
        );
        return MaintenanceShell(
          title: title,
          showBack: true,
          child: Text(localizations.inspectionIntro),
        );
      },
    );
  }
}
