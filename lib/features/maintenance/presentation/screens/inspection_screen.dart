import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/features/maintenance/application/maintenance/maintenance_bloc.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/not_found_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/async_panel.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/charge_card.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_cards.dart';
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
        if (state.status == MaintenanceViewStatus.initial ||
            state.status == MaintenanceViewStatus.loading) {
          return MaintenanceShell(
            title: localizations.inspectionTitle,
            showBack: true,
            child: const AsyncPanel.loading(),
          );
        }
        if (state.status == MaintenanceViewStatus.failure) {
          return MaintenanceShell(
            title: localizations.inspectionTitle,
            showBack: true,
            child: AsyncPanel.error(
              message: localizations.maintenanceLoadFailure,
              onRetry: () => context.read<MaintenanceBloc>().add(
                const MaintenanceRefreshRequested(),
              ),
            ),
          );
        }

        final snapshot = state.snapshot!;
        final inspection = snapshot.findInspectionById(inspectionId);
        final booking = inspection == null
            ? null
            : snapshot.findBookingById(inspection.bookingId);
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
        final charges = snapshot.activeCharges
            .where((charge) => charge.inspectionId == inspection.id)
            .toList(growable: false);
        final chargesById = {
          for (final charge in snapshot.charges) charge.id: charge,
        };

        return MaintenanceShell(
          title: title,
          showBack: true,
          child: _InspectionContent(
            inspection: inspection,
            charges: charges,
            chargesById: chargesById,
          ),
        );
      },
    );
  }
}

class _InspectionContent extends StatelessWidget {
  const _InspectionContent({
    required this.inspection,
    required this.charges,
    required this.chargesById,
  });

  final Inspection inspection;
  final List<Charge> charges;
  final Map<String, Charge> chargesById;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            localizations.inspectionIntro,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppTokens.space24),
          _InspectionSection(
            title: localizations.outstandingChargesSectionTitle,
            emptyMessage: localizations.noOutstandingCharges,
            children: charges
                .map(
                  (charge) => ChargeCard(
                    charge: charge,
                    onTap: () => context.go('/charges/${charge.id}'),
                  ),
                )
                .toList(growable: false),
          ),
          const SizedBox(height: AppTokens.space24),
          LayoutBuilder(
            builder: (context, constraints) {
              final general = _GeneralSection(inspection: inspection);
              final actions = _ActionSection(
                inspection: inspection,
                chargesById: chargesById,
              );
              final updates = _UpdateSection(inspection: inspection);
              if (constraints.maxWidth >= 960) {
                return Row(
                  key: const Key('inspection-desktop-content'),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          general,
                          const SizedBox(height: AppTokens.space24),
                          actions,
                        ],
                      ),
                    ),
                    const SizedBox(width: AppTokens.space24),
                    Expanded(child: updates),
                  ],
                );
              }
              return Column(
                children: [
                  general,
                  const SizedBox(height: AppTokens.space24),
                  actions,
                  const SizedBox(height: AppTokens.space24),
                  updates,
                ],
              );
            },
          ),
          const SizedBox(height: AppTokens.space24),
        ],
      ),
    );
  }
}

class _GeneralSection extends StatelessWidget {
  const _GeneralSection({required this.inspection});

  final Inspection inspection;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _InspectionSection(
      title: localizations.generalSectionTitle,
      emptyMessage: localizations.noGeneralNotes,
      children: inspection.generalNotes
          .map((note) => InspectionNoteCard(note: note))
          .toList(growable: false),
    );
  }
}

class _ActionSection extends StatelessWidget {
  const _ActionSection({required this.inspection, required this.chargesById});

  final Inspection inspection;
  final Map<String, Charge> chargesById;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return _InspectionSection(
      title: localizations.itemActionsSectionTitle,
      emptyMessage: localizations.noItemActions,
      children: inspection.itemActions
          .map((action) {
            final charge = chargesById[action.chargeId];
            return InspectionActionCard(
              key: Key('inspection-action-${action.id}'),
              action: action,
              chargeAmount: charge == null
                  ? null
                  : NumberFormat.simpleCurrency(
                      name: charge.currencyCode,
                      locale: locale,
                    ).format(charge.amountMinor / 100),
              onTap: action.chargeId == null
                  ? null
                  : () => context.go('/charges/${action.chargeId}'),
            );
          })
          .toList(growable: false),
    );
  }
}

class _UpdateSection extends StatelessWidget {
  const _UpdateSection({required this.inspection});

  final Inspection inspection;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _InspectionSection(
      title: localizations.itemUpdatesSectionTitle,
      emptyMessage: localizations.noItemUpdates,
      children: inspection.itemUpdates
          .map((update) => InspectionUpdateCard(update: update))
          .toList(growable: false),
    );
  }
}

class _InspectionSection extends StatelessWidget {
  const _InspectionSection({
    required this.title,
    required this.emptyMessage,
    required this.children,
  });

  final String title;
  final String emptyMessage;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeading(title: title),
        const SizedBox(height: AppTokens.space12),
        if (children.isEmpty)
          AsyncPanel.empty(message: emptyMessage)
        else
          ...children.expand(
            (child) => [child, const SizedBox(height: AppTokens.space12)],
          ),
      ],
    );
  }
}
