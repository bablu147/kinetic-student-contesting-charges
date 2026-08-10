import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class ChargeCard extends StatelessWidget {
  const ChargeCard({required this.charge, required this.onTap, super.key});

  final Charge charge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final status = _statusLabel(localizations);
    final amount = NumberFormat.simpleCurrency(
      name: charge.currencyCode,
      locale: Localizations.localeOf(context).toLanguageTag(),
    ).format(charge.amountMinor / 100);

    return Semantics(
      button: true,
      label: localizations.chargeSummarySemantics(status, charge.item, amount),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.space12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _StatusPill(label: status, charge: charge),
                    ),
                    const SizedBox(width: AppTokens.space8),
                    Text(
                      amount,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.space8),
                Text(
                  charge.item,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppTokens.space4),
                Text(
                  '${_typeLabel(localizations)} · ${charge.notes}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                if (charge.contestReason != null) ...[
                  const SizedBox(height: AppTokens.space8),
                  Text(
                    localizations.contestReasonLabel,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: AppTokens.space4),
                  Text(charge.contestReason!),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _statusLabel(AppLocalizations localizations) {
    return switch (charge.status) {
      ChargeStatus.outstanding => localizations.outstandingStatus,
      ChargeStatus.accepted => localizations.acceptedStatus,
      ChargeStatus.contested => localizations.contestedStatus,
      ChargeStatus.resolvedPaid => localizations.resolvedPaidStatus,
    };
  }

  String _typeLabel(AppLocalizations localizations) {
    return switch (charge.type) {
      ChargeType.replace => localizations.replaceChargeType,
      ChargeType.repair => localizations.repairChargeType,
      ChargeType.clean => localizations.cleanChargeType,
    };
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.charge});

  final String label;
  final Charge charge;

  @override
  Widget build(BuildContext context) {
    final color = switch (charge.status) {
      ChargeStatus.outstanding => AppTokens.outstanding,
      ChargeStatus.accepted => AppTokens.accepted,
      ChargeStatus.contested => AppTokens.contested,
      ChargeStatus.resolvedPaid => Theme.of(context).colorScheme.primary,
    };
    final icon = switch (charge.status) {
      ChargeStatus.outstanding => Icons.schedule_rounded,
      ChargeStatus.accepted => Icons.check_circle_rounded,
      ChargeStatus.contested => Icons.rate_review_rounded,
      ChargeStatus.resolvedPaid => Icons.verified_rounded,
    };

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.space12,
          vertical: AppTokens.space8,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: AppTokens.space4),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
