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
    final content = _content(
      localizations,
      DateFormat.yMMMd(locale).format(charge.deadline.toLocal()),
    );
    final colors = _colors(context);

    return Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(AppTokens.radius16),
          border: Border.all(color: colors.foreground.withValues(alpha: 0.28)),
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
                  color: colors.foreground,
                  borderRadius: BorderRadius.circular(AppTokens.radius12),
                ),
                child: Icon(
                  content.icon,
                  size: 20,
                  color: colors.iconForeground,
                ),
              ),
              const SizedBox(width: AppTokens.space8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppTokens.space4),
                    Text(
                      content.body,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: colors.foreground),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTokens.space4),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: colors.foreground,
                  minimumSize: const Size(48, 48),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.space8,
                  ),
                ),
                onPressed: onAction,
                child: Text(content.action),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _BannerContent _content(AppLocalizations localizations, String deadline) {
    return switch (charge.status) {
      ChargeStatus.outstanding => _BannerContent(
        title: localizations.outstandingBannerTitle,
        body: localizations.outstandingBannerBody(deadline),
        action: localizations.viewAction,
        icon: Icons.schedule_rounded,
      ),
      ChargeStatus.accepted => _BannerContent(
        title: localizations.acceptedBannerTitle,
        body: localizations.acceptedBannerBody,
        action: localizations.viewAction,
        icon: Icons.check_circle_outline_rounded,
      ),
      ChargeStatus.contested => _BannerContent(
        title: localizations.contestedBannerTitle,
        body: localizations.contestedBannerBody,
        action: localizations.viewAction,
        icon: Icons.rate_review_outlined,
      ),
      ChargeStatus.resolvedPaid => _BannerContent(
        title: localizations.resolvedBannerTitle,
        body: localizations.resolvedBannerBody,
        action: localizations.viewAction,
        icon: Icons.verified_outlined,
      ),
    };
  }

  _BannerColors _colors(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return switch (charge.status) {
      ChargeStatus.outstanding => _BannerColors(
        background: isDark ? const Color(0xFF3B211F) : const Color(0xFFFFEDEA),
        foreground: isDark ? const Color(0xFFFFB4AB) : AppTokens.outstanding,
        iconForeground: isDark ? const Color(0xFF3B211F) : Colors.white,
      ),
      ChargeStatus.accepted => _BannerColors(
        background: isDark ? const Color(0xFF14352B) : const Color(0xFFE5F5ED),
        foreground: isDark ? const Color(0xFF79DDB6) : AppTokens.accepted,
        iconForeground: isDark ? const Color(0xFF14352B) : Colors.white,
      ),
      ChargeStatus.contested => _BannerColors(
        background: isDark ? const Color(0xFF3A3016) : const Color(0xFFFFF2D1),
        foreground: isDark ? const Color(0xFFF2C66D) : AppTokens.contested,
        iconForeground: isDark ? const Color(0xFF3A3016) : Colors.white,
      ),
      ChargeStatus.resolvedPaid => _BannerColors(
        background: isDark ? const Color(0xFF193149) : const Color(0xFFE7F1FC),
        foreground: isDark ? const Color(0xFFA8C8F0) : AppTokens.navy,
        iconForeground: isDark ? const Color(0xFF193149) : Colors.white,
      ),
    };
  }
}

class _BannerContent {
  const _BannerContent({
    required this.title,
    required this.body,
    required this.action,
    required this.icon,
  });

  final String title;
  final String body;
  final String action;
  final IconData icon;
}

class _BannerColors {
  const _BannerColors({
    required this.background,
    required this.foreground,
    required this.iconForeground,
  });

  final Color background;
  final Color foreground;
  final Color iconForeground;
}
