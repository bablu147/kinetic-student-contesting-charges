import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class MaintenanceShell extends StatelessWidget {
  const MaintenanceShell({
    required this.title,
    required this.child,
    this.showBack = false,
    this.showBottomNavigation = false,
    super.key,
  });

  final String title;
  final Widget child;
  final bool showBack;
  final bool showBottomNavigation;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: showBack
            ? IconButton(
                tooltip: localizations.backAction,
                onPressed: () => context.canPop()
                    ? context.pop()
                    : context.go('/maintenance'),
                icon: const Icon(Icons.arrow_back_rounded),
              )
            : null,
        title: Text(title),
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            key: const Key('responsive-content'),
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.sizeOf(context).width >= 600
                    ? AppTokens.space24
                    : AppTokens.space16,
                vertical: AppTokens.space16,
              ),
              child: child,
            ),
          ),
        ),
      ),
      bottomNavigationBar: showBottomNavigation
          ? NavigationBar(
              selectedIndex: 2,
              onDestinationSelected: (index) {
                if (index == 2) {
                  context.go('/maintenance');
                  return;
                }
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(localizations.outsideDemoMessage)),
                  );
              },
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home_rounded),
                  label: localizations.homeNavigation,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.menu_book_outlined),
                  selectedIcon: const Icon(Icons.menu_book_rounded),
                  label: localizations.bookNavigation,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.home_repair_service_outlined),
                  selectedIcon: const Icon(Icons.home_repair_service_rounded),
                  label: localizations.maintenanceNavigation,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.notifications_outlined),
                  selectedIcon: const Icon(Icons.notifications_rounded),
                  label: localizations.notificationsNavigation,
                ),
              ],
            )
          : null,
    );
  }
}
