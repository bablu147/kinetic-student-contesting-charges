import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inspection.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/inventory_report.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_task.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    required this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        if (actionLabel != null)
          TextButton.icon(
            onPressed: onAction,
            icon: const Icon(Icons.add_rounded),
            label: Text(actionLabel!),
          ),
      ],
    );
  }
}

class InventoryCard extends StatelessWidget {
  const InventoryCard({required this.report, required this.onTap, super.key});

  final InventoryReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final date = _formatDate(context, report.completedOn);
    return _LinkedCard(
      icon: Icons.inventory_2_outlined,
      title: report.title,
      subtitle: localizations.inventoryCompletedOn(date),
      statusLabel: localizations.completedStatus,
      linkLabel: localizations.viewReportAction,
      onTap: onTap,
    );
  }
}

class InspectionCard extends StatelessWidget {
  const InspectionCard({
    required this.inspection,
    required this.onTap,
    super.key,
  });

  final Inspection inspection;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final type = switch (inspection.type) {
      InspectionType.preArrival => localizations.preArrivalLabel,
      InspectionType.postArrival => localizations.postArrivalLabel,
    };
    return _LinkedCard(
      icon: Icons.fact_check_outlined,
      title: type,
      subtitle: _formatDate(context, inspection.inspectedOn),
      statusLabel: localizations.completedStatus,
      showChevron: true,
      onTap: onTap,
    );
  }
}

class TaskCard extends StatelessWidget {
  const TaskCard({required this.task, super.key});

  final MaintenanceTask task;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final status = switch (task.status) {
      MaintenanceTaskStatus.newTask => localizations.newTaskStatus,
      MaintenanceTaskStatus.inProgress => localizations.inProgressTaskStatus,
      MaintenanceTaskStatus.outstanding => localizations.outstandingTaskStatus,
      MaintenanceTaskStatus.accepted => localizations.acceptedTaskStatus,
    };
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.space16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    localizations.taskReference(task.id),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.space8,
                    vertical: AppTokens.space4,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(status),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.space12),
            Text(task.category, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppTokens.space4),
            Text(task.notes),
            const SizedBox(height: AppTokens.space8),
            Text(
              task.location,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppTokens.space4),
            Text(
              localizations.taskRaisedOn(_formatDate(context, task.raisedOn)),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InspectionNoteCard extends StatelessWidget {
  const InspectionNoteCard({required this.note, super.key});

  final InspectionNote note;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.space16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.notes_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: AppTokens.space12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _formatDate(context, note.notedOn),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: AppTokens.space8),
                  Text(note.text),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InspectionActionCard extends StatelessWidget {
  const InspectionActionCard({
    required this.action,
    this.chargeAmount,
    this.onTap,
    super.key,
  });

  final InspectionItemAction action;
  final String? chargeAmount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final content = Padding(
      padding: const EdgeInsets.all(AppTokens.space12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (action.evidenceAssetPath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTokens.radius12),
              child: Image.asset(
                action.evidenceAssetPath!,
                width: 88,
                height: 88,
                fit: BoxFit.cover,
                semanticLabel: localizations.inspectionEvidenceSemantics(
                  action.item,
                ),
                errorBuilder: (context, error, stackTrace) => Semantics(
                  container: true,
                  image: true,
                  label: localizations.inspectionEvidenceUnavailableSemantics(
                    action.item,
                  ),
                  excludeSemantics: true,
                  child: Container(
                    width: 88,
                    height: 88,
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image_outlined),
                  ),
                ),
              ),
            )
          else
            Semantics(
              container: true,
              image: true,
              label: localizations.inspectionEvidenceMissingSemantics(
                action.item,
              ),
              excludeSemantics: true,
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppTokens.radius12),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.build_outlined),
              ),
            ),
          const SizedBox(width: AppTokens.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  action.item,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppTokens.space4),
                Text(action.notes),
                const SizedBox(height: AppTokens.space8),
                Text(
                  action.location,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                if (chargeAmount != null) ...[
                  const SizedBox(height: AppTokens.space8),
                  Text(
                    localizations.chargeAmountLine(chargeAmount!),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: AppTokens.space4),
            Icon(
              Icons.chevron_right_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
          ],
        ],
      ),
    );

    return Semantics(
      button: onTap != null,
      label: onTap == null
          ? null
          : localizations.viewChargeForItemSemantics(action.item),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}

class InspectionUpdateCard extends StatelessWidget {
  const InspectionUpdateCard({required this.update, super.key});

  final InspectionItemUpdate update;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final accepted = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF79DDB6)
        : AppTokens.accepted;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.space16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.check_circle_outline_rounded, color: accepted),
            const SizedBox(width: AppTokens.space12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    update.item,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppTokens.space4),
                  Text(
                    localizations.noActionRequiredLabel,
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: accepted),
                  ),
                  const SizedBox(height: AppTokens.space8),
                  Text(update.conditionNote),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkedCard extends StatelessWidget {
  const _LinkedCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.statusLabel,
    this.linkLabel,
    this.showChevron = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? statusLabel;
  final String? linkLabel;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 76),
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.space16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppTokens.radius12),
                  ),
                  child: Icon(
                    icon,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: AppTokens.space12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          if (statusLabel != null) ...[
                            const SizedBox(width: AppTokens.space8),
                            _CompletedChip(label: statusLabel!),
                          ],
                        ],
                      ),
                      const SizedBox(height: AppTokens.space4),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (linkLabel != null) ...[
                        const SizedBox(height: AppTokens.space8),
                        Text(
                          linkLabel!,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                decoration: TextDecoration.underline,
                              ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (showChevron) ...[
                  const SizedBox(width: AppTokens.space8),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CompletedChip extends StatelessWidget {
  const _CompletedChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF79DDB6)
        : AppTokens.accepted;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.space8,
        vertical: AppTokens.space4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: color),
          const SizedBox(width: AppTokens.space4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.yMMMd(locale).format(date.toLocal());
}
