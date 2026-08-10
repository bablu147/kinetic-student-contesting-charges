import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/app/theme/app_theme.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/charge_card.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/status_banner.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

void main() {
  testWidgets('status components match the mobile golden', (tester) async {
    tester.view.physicalSize = const Size(390, 1120);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_GoldenApp(child: _StatusComponents()));
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(const Key('status-components')),
      matchesGoldenFile('../goldens/status_components_mobile.png'),
    );
  });

  testWidgets('status components match the desktop golden', (tester) async {
    tester.view.physicalSize = const Size(900, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_GoldenApp(child: _StatusComponents(wide: true)));
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(const Key('status-components')),
      matchesGoldenFile('../goldens/status_components_desktop.png'),
    );
  });

  testWidgets('status components match the dark mobile golden', (tester) async {
    tester.view.physicalSize = const Size(390, 1120);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _GoldenApp(themeMode: ThemeMode.dark, child: _StatusComponents()),
    );
    await tester.pumpAndSettle();

    expect(
      Theme.of(
        tester.element(find.byKey(const Key('status-components'))),
      ).brightness,
      Brightness.dark,
    );
    expect(
      Theme.of(
        tester.element(find.byKey(const Key('status-components'))),
      ).cardTheme.color,
      AppTokens.cardDark,
    );
    await expectLater(
      find.byKey(const Key('status-components')),
      matchesGoldenFile('../goldens/status_components_dark_mobile.png'),
    );
  });
}

class _GoldenApp extends StatelessWidget {
  const _GoldenApp({required this.child, this.themeMode = ThemeMode.light});

  final Widget child;
  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      localizationsDelegates: const [
        ...AppLocalizations.localizationsDelegates,
        GlobalMaterialLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Center(child: child)),
    );
  }
}

class _StatusComponents extends StatelessWidget {
  const _StatusComponents({this.wide = false});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final charge = Charge(
      id: 'charge-golden',
      bookingId: 'booking-001',
      type: ChargeType.replace,
      item: 'Wardrobe',
      notes: 'Doors are hanging off.',
      amountMinor: 2500,
      currencyCode: 'GBP',
      raisedAt: DateTime.utc(2026, 7, 25),
      status: ChargeStatus.outstanding,
    );
    final variants = [
      charge,
      charge.copyWith(status: ChargeStatus.accepted),
      charge.copyWith(
        status: ChargeStatus.contested,
        contestReason: 'The damage was present before my arrival.',
      ),
    ];
    return RepaintBoundary(
      key: const Key('status-components'),
      child: Container(
        width: wide ? 820 : 390,
        color: Theme.of(context).colorScheme.surface,
        padding: const EdgeInsets.all(24),
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: variants
                    .map(
                      (variant) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: _Variant(charge: variant),
                        ),
                      ),
                    )
                    .toList(),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: variants
                    .map(
                      (variant) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _Variant(charge: variant),
                      ),
                    )
                    .toList(),
              ),
      ),
    );
  }
}

class _Variant extends StatelessWidget {
  const _Variant({required this.charge});

  final Charge charge;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusBanner(charge: charge, onAction: () {}),
        const SizedBox(height: 10),
        ChargeCard(charge: charge, onTap: () {}),
      ],
    );
  }
}
