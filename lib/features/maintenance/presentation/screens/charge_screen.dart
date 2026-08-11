import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/application/charge/charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/presentation/screens/not_found_screen.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/async_panel.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/evidence_viewer.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_cards.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class ChargeScreen extends StatelessWidget {
  const ChargeScreen({required this.chargeId, super.key});

  final String chargeId;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocConsumer<ChargeCubit, ChargeState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == ChargeViewStatus.success,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(localizations.acceptedConfirmationMessage)),
          );
        context.go('/maintenance');
      },
      builder: (context, state) {
        if (state.failure is ChargeNotFoundFailure) {
          return const NotFoundScreen(kind: NotFoundKind.charge);
        }
        return MaintenanceShell(
          title: localizations.chargeTitle,
          showBack: true,
          child: switch (state.status) {
            ChargeViewStatus.initial ||
            ChargeViewStatus.loading => const AsyncPanel.loading(),
            ChargeViewStatus.failure when state.charge == null =>
              AsyncPanel.error(
                message: localizations.chargeLoadFailure,
                onRetry: context.read<ChargeCubit>().load,
              ),
            _ => _ChargeContent(
              charge: state.charge!,
              isSubmitting: state.status == ChargeViewStatus.submitting,
              showFailure:
                  state.status == ChargeViewStatus.failure &&
                  state.charge != null,
            ),
          },
        );
      },
    );
  }
}

class _ChargeContent extends StatelessWidget {
  const _ChargeContent({
    required this.charge,
    required this.isSubmitting,
    required this.showFailure,
  });

  final Charge charge;
  final bool isSubmitting;
  final bool showFailure;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final amount = NumberFormat.simpleCurrency(
      name: charge.currencyCode,
      locale: locale,
    ).format(charge.amountMinor / 100);
    final deadline = DateFormat.yMMMd(locale).format(charge.deadline.toLocal());
    final statusMessage = switch (charge.status) {
      ChargeStatus.outstanding => localizations.chargeDeadlineBody(deadline),
      ChargeStatus.accepted => localizations.acceptedChargeDetailBody,
      ChargeStatus.contested => localizations.contestedChargeDetailBody,
      ChargeStatus.resolvedPaid => localizations.resolvedPaidChargeDetailBody,
    };
    final details = _DetailsPanel(charge: charge, amount: amount);
    final evidence = _EvidencePanel(charge: charge);
    final actions = _DecisionActions(
      charge: charge,
      isSubmitting: isSubmitting,
    );

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showFailure) ...[
            _FailureBanner(message: localizations.chargeAcceptanceFailure),
            const SizedBox(height: AppTokens.space16),
          ],
          _ChargeStatusBanner(message: statusMessage, status: charge.status),
          const SizedBox(height: AppTokens.space24),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 960) {
                return Row(
                  key: const Key('charge-desktop-content'),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: details),
                    const SizedBox(width: AppTokens.space24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          evidence,
                          const SizedBox(height: AppTokens.space24),
                          actions,
                        ],
                      ),
                    ),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  details,
                  const SizedBox(height: AppTokens.space24),
                  evidence,
                  const SizedBox(height: AppTokens.space24),
                  actions,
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

class _DetailsPanel extends StatelessWidget {
  const _DetailsPanel({required this.charge, required this.amount});

  final Charge charge;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final type = switch (charge.type) {
      ChargeType.replace => localizations.replaceChargeType,
      ChargeType.repair => localizations.repairChargeType,
      ChargeType.clean => localizations.cleanChargeType,
    };
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.space16),
        child: Column(
          children: [
            _ReadOnlyField(
              icon: Icons.chair_outlined,
              label: localizations.itemFieldLabel,
              value: charge.item,
            ),
            const Divider(height: AppTokens.space24),
            _ReadOnlyField(
              icon: Icons.build_outlined,
              label: localizations.typeFieldLabel,
              value: type,
            ),
            const Divider(height: AppTokens.space24),
            _ReadOnlyField(
              icon: Icons.notes_rounded,
              label: localizations.notesFieldLabel,
              value: charge.notes,
            ),
            const Divider(height: AppTokens.space24),
            _ReadOnlyField(
              icon: Icons.payments_outlined,
              label: localizations.amountFieldLabel,
              value: amount,
              emphasize: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadOnlyField extends StatelessWidget {
  const _ReadOnlyField({
    required this.icon,
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: AppTokens.space12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppTokens.space4),
              Text(
                value,
                style: emphasize
                    ? Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      )
                    : Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EvidencePanel extends StatelessWidget {
  const _EvidencePanel({required this.charge});

  final Charge charge;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeading(title: localizations.evidenceSectionTitle),
        const SizedBox(height: AppTokens.space12),
        EvidenceRail(
          assetPaths: charge.evidenceAssetPaths,
          chargeId: charge.id,
          bookingId: charge.bookingId,
        ),
      ],
    );
  }
}

class _DecisionActions extends StatelessWidget {
  const _DecisionActions({required this.charge, required this.isSubmitting});

  final Charge charge;
  final bool isSubmitting;

  @override
  Widget build(BuildContext context) {
    if (charge.status != ChargeStatus.outstanding) {
      return const SizedBox.shrink();
    }
    final localizations = AppLocalizations.of(context)!;
    final contestColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFFFFB4AB)
        : AppTokens.outstanding;
    return Semantics(
      liveRegion: isSubmitting,
      label: isSubmitting ? localizations.acceptingChargeSemantics : null,
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: contestColor,
                side: BorderSide(color: contestColor, width: 1.5),
              ),
              onPressed: isSubmitting
                  ? null
                  : () => context.go('/charges/${charge.id}/contest'),
              child: Text(localizations.contestAction),
            ),
          ),
          const SizedBox(width: AppTokens.space12),
          Expanded(
            child: FilledButton(
              onPressed: isSubmitting ? null : () => _accept(context),
              child: isSubmitting
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(localizations.acceptAction),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _accept(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const AcceptChargeDialog(),
    );
    if (confirmed == true && context.mounted) {
      await context.read<ChargeCubit>().accept();
    }
  }
}

class AcceptChargeDialog extends StatelessWidget {
  const AcceptChargeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: const Icon(Icons.receipt_long_outlined),
      title: Text(localizations.acceptChargeDialogTitle),
      content: Text(localizations.acceptChargeDialogBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(localizations.cancelAction),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(localizations.confirmAcceptAction),
        ),
      ],
    );
  }
}

class _ChargeStatusBanner extends StatelessWidget {
  const _ChargeStatusBanner({required this.message, required this.status});

  final String message;
  final ChargeStatus status;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, icon) = switch (status) {
      ChargeStatus.outstanding => (
        Theme.of(context).colorScheme.primaryContainer,
        Theme.of(context).colorScheme.onPrimaryContainer,
        Icons.event_available_outlined,
      ),
      ChargeStatus.accepted => (
        Theme.of(context).colorScheme.secondaryContainer,
        Theme.of(context).colorScheme.onSecondaryContainer,
        Icons.check_circle_outline_rounded,
      ),
      ChargeStatus.contested => (
        Theme.of(context).colorScheme.tertiaryContainer,
        Theme.of(context).colorScheme.onTertiaryContainer,
        Icons.rate_review_outlined,
      ),
      ChargeStatus.resolvedPaid => (
        Theme.of(context).colorScheme.surfaceContainerHighest,
        Theme.of(context).colorScheme.onSurfaceVariant,
        Icons.verified_outlined,
      ),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppTokens.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.space16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: foreground),
            const SizedBox(width: AppTokens.space12),
            Expanded(
              child: Text(message, style: TextStyle(color: foreground)),
            ),
          ],
        ),
      ),
    );
  }
}

class _FailureBanner extends StatelessWidget {
  const _FailureBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(AppTokens.radius12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.space16),
          child: Text(
            message,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
          ),
        ),
      ),
    );
  }
}
