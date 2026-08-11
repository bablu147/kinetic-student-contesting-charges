import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class StatusBanner extends StatelessWidget {
  const StatusBanner({required this.charge, required this.onAction, super.key});

  final Charge charge;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final spec = _spec(
      context,
      localizations,
      DateFormat.yMMMd(locale).format(charge.deadline.toLocal()),
    );
    // Resolved charges carry no banner; they only appear on the History tab.
    if (spec == null) return const SizedBox.shrink();

    return Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: spec.background,
          borderRadius: BorderRadius.circular(AppTokens.radius16),
          border: Border.all(color: spec.foreground.withValues(alpha: 0.28)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.space12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: spec.foreground,
                  borderRadius: BorderRadius.circular(AppTokens.radius12),
                ),
                child: Icon(spec.icon, size: 20, color: spec.iconForeground),
              ),
              const SizedBox(width: AppTokens.space8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      spec.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: spec.foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppTokens.space4),
                    Text(
                      spec.body,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: spec.foreground),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTokens.space4),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: spec.foreground,
                  minimumSize: const Size(48, 48),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.space8,
                  ),
                ),
                onPressed: onAction,
                child: Text(spec.action),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _BannerSpec? _spec(
    BuildContext context,
    AppLocalizations localizations,
    String deadline,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return switch (charge.status) {
      ChargeStatus.outstanding => _BannerSpec(
        title: localizations.outstandingBannerTitle,
        body: localizations.outstandingBannerBody(deadline),
        action: localizations.viewAction,
        icon: Icons.info_outline_rounded,
        background: isDark ? const Color(0xFF193149) : const Color(0xFFE7F1FC),
        foreground: isDark ? const Color(0xFFA8C8F0) : AppTokens.navy,
        iconForeground: isDark ? const Color(0xFF193149) : Colors.white,
      ),
      ChargeStatus.accepted => _BannerSpec(
        title: localizations.acceptedBannerTitle,
        body: localizations.acceptedBannerBody,
        action: localizations.payAction,
        icon: Icons.check_circle_outline_rounded,
        background: isDark ? const Color(0xFF14352B) : const Color(0xFFE5F5ED),
        foreground: isDark ? const Color(0xFF79DDB6) : AppTokens.accepted,
        iconForeground: isDark ? const Color(0xFF14352B) : Colors.white,
      ),
      ChargeStatus.contested => _BannerSpec(
        title: localizations.contestedBannerTitle,
        body: localizations.contestedBannerBody,
        action: localizations.viewAction,
        icon: Icons.rate_review_outlined,
        background: isDark ? const Color(0xFF3A3016) : const Color(0xFFFFF2D1),
        foreground: isDark ? const Color(0xFFF2C66D) : AppTokens.contested,
        iconForeground: isDark ? const Color(0xFF3A3016) : Colors.white,
      ),
      ChargeStatus.resolvedPaid => null,
    };
  }
}

class _BannerSpec {
  const _BannerSpec({
    required this.title,
    required this.body,
    required this.action,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.iconForeground,
  });

  final String title;
  final String body;
  final String action;
  final IconData icon;
  final Color background;
  final Color foreground;
  final Color iconForeground;
}
