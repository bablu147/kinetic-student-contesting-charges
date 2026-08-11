import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

enum NotFoundKind { charge, inspection, route }

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({required this.kind, super.key});

  final NotFoundKind kind;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final title = switch (kind) {
      NotFoundKind.charge => localizations.chargeNotFoundTitle,
      NotFoundKind.inspection => localizations.inspectionNotFoundTitle,
      NotFoundKind.route => localizations.pageNotFoundTitle,
    };
    return MaintenanceShell(
      title: title,
      showBack: true,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded, size: 48),
            const SizedBox(height: 16),
            Text(localizations.notFoundBody, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go('/maintenance'),
              child: Text(localizations.backToMaintenanceAction),
            ),
          ],
        ),
      ),
    );
  }
}
