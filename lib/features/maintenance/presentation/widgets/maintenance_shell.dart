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
        toolbarHeight: 120,
        foregroundColor: Colors.white,
        backgroundColor: AppTokens.navyDark,
        surfaceTintColor: Colors.transparent,
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/property_header.webp',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              excludeFromSemantics: true,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x55101A2E), Color(0xE6172744)],
                ),
              ),
            ),
          ],
        ),
        leading: showBack
            ? IconButton(
                tooltip: localizations.backAction,
                onPressed: () => context.canPop()
                    ? context.pop()
                    : context.go('/maintenance'),
                icon: const Icon(Icons.arrow_back_rounded),
              )
            : null,
        title: Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            shadows: const [Shadow(color: Color(0x66000000), blurRadius: 8)],
          ),
        ),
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
