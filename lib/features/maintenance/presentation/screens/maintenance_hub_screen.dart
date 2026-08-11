import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/features/maintenance/application/maintenance/maintenance_bloc.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/booking.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inventory_report.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_snapshot.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_task.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/async_panel.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/charge_card.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_cards.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/status_banner.dart';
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
            MaintenanceViewStatus.initial ||
            MaintenanceViewStatus.loading => const AsyncPanel.loading(),
            MaintenanceViewStatus.failure => AsyncPanel.error(
              message: localizations.maintenanceLoadFailure,
              onRetry: () => context.read<MaintenanceBloc>().add(
                const MaintenanceRefreshRequested(),
              ),
            ),
            MaintenanceViewStatus.success => _HubContent(state: state),
          };
        },
      ),
    );
  }
}

class _HubContent extends StatelessWidget {
  const _HubContent({required this.state});

  final MaintenanceState state;

  @override
  Widget build(BuildContext context) {
    final snapshot = state.snapshot;
    if (snapshot == null || snapshot.bookings.isEmpty) {
      return AsyncPanel.empty(
        message: AppLocalizations.of(context)!.noBookingLabel,
      );
    }

    final bookingId = state.selectedBookingId ?? snapshot.bookings.first.id;
    final inventory = snapshot.inventoryReports
        .where((report) => report.bookingId == bookingId)
        .toList(growable: false);
    final inspections = snapshot.inspections
        .where((inspection) => inspection.bookingId == bookingId)
        .toList(growable: false);
    final tasks = snapshot.tasks
        .where((task) => task.bookingId == bookingId)
        .toList(growable: false);
    final activeCharges = snapshot.activeCharges
        .where((charge) => charge.bookingId == bookingId)
        .toList(growable: false);
    final historyCharges = snapshot.historyCharges
        .where((charge) => charge.bookingId == bookingId)
        .toList(growable: false);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _HubTabs(selected: state.selectedTab),
          const SizedBox(height: AppTokens.space16),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 960) {
                return Row(
                  key: const Key('hub-desktop-columns'),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _LeftColumn(
                        snapshot: snapshot,
                        bookingId: bookingId,
                        inventory: inventory,
                        inspections: inspections,
                      ),
                    ),
                    const SizedBox(width: AppTokens.space24),
                    Expanded(
                      child: state.selectedTab == MaintenanceTab.open
                          ? _OpenRightColumn(
                              activeCharges: activeCharges,
                              tasks: tasks,
                            )
                          : _HistoryColumn(charges: historyCharges),
                    ),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _BookingSelector(
                    bookings: snapshot.bookings,
                    selectedBookingId: bookingId,
                  ),
                  const SizedBox(height: AppTokens.space24),
                  if (state.selectedTab == MaintenanceTab.open) ...[
                    if (activeCharges.isNotEmpty) ...[
                      StatusBanner(
                        charge: _bannerCharge(activeCharges),
                        onAction: () => _onBannerAction(
                          context,
                          _bannerCharge(activeCharges),
                        ),
                      ),
                      const SizedBox(height: AppTokens.space24),
                    ],
                    _InventorySection(reports: inventory),
                    const SizedBox(height: AppTokens.space24),
                    _InspectionSection(inspections: inspections),
                    const SizedBox(height: AppTokens.space24),
                    _TaskSection(tasks: tasks),
                    const SizedBox(height: AppTokens.space24),
                    _ChargeSection(charges: activeCharges),
                  ] else
                    _HistoryColumn(charges: historyCharges),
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

class _HubTabs extends StatelessWidget {
  const _HubTabs({required this.selected});

  final MaintenanceTab selected;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return SegmentedButton<MaintenanceTab>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(
          value: MaintenanceTab.open,
          icon: const Icon(Icons.inbox_outlined),
          label: Text(localizations.openTabLabel),
        ),
        ButtonSegment(
          value: MaintenanceTab.history,
          icon: const Icon(Icons.history_rounded),
          label: Text(localizations.historyTabLabel),
        ),
      ],
      selected: {selected},
      onSelectionChanged: (selection) {
        context.read<MaintenanceBloc>().add(
          MaintenanceTabSelected(selection.first),
        );
      },
    );
  }
}

class _LeftColumn extends StatelessWidget {
  const _LeftColumn({
    required this.snapshot,
    required this.bookingId,
    required this.inventory,
    required this.inspections,
  });

  final MaintenanceSnapshot snapshot;
  final String bookingId;
  final List<InventoryReport> inventory;
  final List<Inspection> inspections;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _BookingSelector(
          bookings: snapshot.bookings,
          selectedBookingId: bookingId,
        ),
        const SizedBox(height: AppTokens.space24),
        _InventorySection(reports: inventory),
        const SizedBox(height: AppTokens.space24),
        _InspectionSection(inspections: inspections),
      ],
    );
  }
}

class _OpenRightColumn extends StatelessWidget {
  const _OpenRightColumn({required this.activeCharges, required this.tasks});

  final List<Charge> activeCharges;
  final List<MaintenanceTask> tasks;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (activeCharges.isNotEmpty) ...[
          StatusBanner(
            charge: _bannerCharge(activeCharges),
            onAction: () =>
                _onBannerAction(context, _bannerCharge(activeCharges)),
          ),
          const SizedBox(height: AppTokens.space24),
        ],
        _TaskSection(tasks: tasks),
        const SizedBox(height: AppTokens.space24),
        _ChargeSection(charges: activeCharges),
      ],
    );
  }
}

class _BookingSelector extends StatelessWidget {
  const _BookingSelector({
    required this.bookings,
    required this.selectedBookingId,
  });

  final List<Booking> bookings;
  final String selectedBookingId;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    return DropdownButtonFormField<String>(
      key: const Key('booking-selector'),
      initialValue: selectedBookingId,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: localizations.bookingLabel,
        prefixIcon: const Icon(Icons.apartment_rounded),
      ),
      items: bookings
          .map(
            (booking) => DropdownMenuItem(
              value: booking.id,
              child: Text(
                localizations.bookingDateRange(
                  dateFormat.format(booking.startsOn.toLocal()),
                  dateFormat.format(booking.endsOn.toLocal()),
                  booking.propertyCode,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(growable: false),
      onChanged: (bookingId) {
        if (bookingId == null) return;
        context.read<MaintenanceBloc>().add(
          MaintenanceBookingSelected(bookingId),
        );
      },
    );
  }
}

class _InventorySection extends StatelessWidget {
  const _InventorySection({required this.reports});

  final List<InventoryReport> reports;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _Section(
      heading: SectionHeading(title: localizations.inventorySectionTitle),
      emptyMessage: localizations.noInventoryForBooking,
      children: reports
          .map(
            (report) => InventoryCard(
              report: report,
              onTap: () => _showOutsideDemoMessage(context),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _InspectionSection extends StatelessWidget {
  const _InspectionSection({required this.inspections});

  final List<Inspection> inspections;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _Section(
      heading: SectionHeading(title: localizations.inspectionsSectionTitle),
      emptyMessage: localizations.noInspectionsForBooking,
      children: inspections
          .map(
            (inspection) => InspectionCard(
              inspection: inspection,
              onTap: () =>
                  context.go('/maintenance/inspections/${inspection.id}'),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _TaskSection extends StatelessWidget {
  const _TaskSection({required this.tasks});

  final List<MaintenanceTask> tasks;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _Section(
      heading: SectionHeading(
        title: localizations.openTasksSectionTitle,
        actionLabel: localizations.raiseTaskAction,
        onAction: () => _showOutsideDemoMessage(context),
      ),
      emptyMessage: localizations.noOpenTasksForBooking,
      children: tasks
          .map((task) => TaskCard(task: task))
          .toList(growable: false),
    );
  }
}

class _ChargeSection extends StatelessWidget {
  const _ChargeSection({required this.charges});

  final List<Charge> charges;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _Section(
      heading: SectionHeading(title: localizations.chargesSectionTitle),
      emptyMessage: localizations.noOpenChargesForBooking,
      children: charges
          .map(
            (charge) => ChargeCard(
              key: Key('charge-card-${charge.id}'),
              charge: charge,
              onTap: () => _openCharge(context, charge),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _HistoryColumn extends StatelessWidget {
  const _HistoryColumn({required this.charges});

  final List<Charge> charges;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _Section(
      heading: SectionHeading(title: localizations.historyTabLabel),
      emptyMessage: localizations.noChargeHistoryForBooking,
      children: charges
          .map(
            (charge) => ChargeCard(
              key: Key('charge-card-${charge.id}'),
              charge: charge,
              onTap: () => _openCharge(context, charge),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.heading,
    required this.emptyMessage,
    required this.children,
  });

  final Widget heading;
  final String emptyMessage;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        heading,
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

void _openCharge(BuildContext context, Charge charge) {
  context.go('/charges/${charge.id}');
}

/// An outstanding charge always wins the banner slot, whatever its position,
/// so a decided charge can never hide a pending deadline.
Charge _bannerCharge(List<Charge> activeCharges) {
  for (final charge in activeCharges) {
    if (charge.status == ChargeStatus.outstanding) return charge;
  }
  return activeCharges.first;
}

void _onBannerAction(BuildContext context, Charge charge) {
  // The accepted banner's Pay action leads to the statement, which is out of
  // scope for this module; every other state opens the charge itself.
  if (charge.status == ChargeStatus.accepted) {
    _showOutsideDemoMessage(context);
  } else {
    _openCharge(context, charge);
  }
}

void _showOutsideDemoMessage(BuildContext context) {
  final localizations = AppLocalizations.of(context)!;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(localizations.outsideDemoMessage)));
}
