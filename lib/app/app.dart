import 'package:flutter/material.dart';
import 'package:kinetic_charges/app/theme/app_theme.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class KineticChargesApp extends StatelessWidget {
  const KineticChargesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const _MaintenanceLanding(),
    );
  }
}

class _MaintenanceLanding extends StatelessWidget {
  const _MaintenanceLanding();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.maintenanceHubTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}
