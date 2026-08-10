import 'package:flutter/material.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class AsyncPanel extends StatelessWidget {
  const AsyncPanel.loading({super.key})
    : message = null,
      onRetry = null,
      _kind = _AsyncPanelKind.loading;

  const AsyncPanel.error({
    required this.message,
    required this.onRetry,
    super.key,
  }) : _kind = _AsyncPanelKind.error;

  const AsyncPanel.empty({required this.message, super.key})
    : onRetry = null,
      _kind = _AsyncPanelKind.empty;

  final String? message;
  final VoidCallback? onRetry;
  final _AsyncPanelKind _kind;

  @override
  Widget build(BuildContext context) {
    if (_kind == _AsyncPanelKind.loading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppTokens.space32),
          child: CircularProgressIndicator(),
        ),
      );
    }

    final isError = _kind == _AsyncPanelKind.error;
    return Semantics(
      liveRegion: isError,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.space24,
            vertical: AppTokens.space32,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isError ? Icons.cloud_off_outlined : Icons.inbox_outlined,
                size: 32,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: AppTokens.space12),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              if (isError) ...[
                const SizedBox(height: AppTokens.space16),
                OutlinedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(AppLocalizations.of(context)!.tryAgainAction),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

enum _AsyncPanelKind { loading, error, empty }
