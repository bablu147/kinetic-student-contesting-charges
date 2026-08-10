import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kinetic_charges/app/theme/app_tokens.dart';
import 'package:kinetic_charges/features/maintenance/application/contest/contest_charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/presentation/widgets/maintenance_shell.dart';
import 'package:kinetic_charges/l10n/app_localizations.dart';

class ContestChargeScreen extends StatelessWidget {
  const ContestChargeScreen({required this.chargeId, super.key});

  final String chargeId;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return MaintenanceShell(
      title: localizations.contestChargeTitle,
      showBack: true,
      child: BlocConsumer<ContestChargeCubit, ContestChargeState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            current.status == SubmissionStatus.success,
        listener: (context, state) => context.go('/maintenance'),
        builder: (context, state) {
          final isSubmitting = state.status == SubmissionStatus.submitting;
          final isFailure = state.status == SubmissionStatus.failure;
          return SingleChildScrollView(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(
                      Icons.rate_review_outlined,
                      size: 40,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: AppTokens.space16),
                    Text(
                      localizations.contestChargeInstruction,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppTokens.space24),
                    if (isFailure) ...[
                      _ContestFailureBanner(
                        message: localizations.contestSubmissionFailure,
                      ),
                      const SizedBox(height: AppTokens.space16),
                    ],
                    TextField(
                      key: const Key('contest-reason'),
                      minLines: 5,
                      maxLines: 10,
                      maxLength: 500,
                      autofocus: false,
                      enabled: !isSubmitting,
                      textCapitalization: TextCapitalization.sentences,
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        labelText: localizations.reasonLabel,
                        helperText: localizations.reasonGuidance,
                        helperMaxLines: 3,
                        alignLabelWithHint: true,
                      ),
                      onChanged: context
                          .read<ContestChargeCubit>()
                          .reasonChanged,
                    ),
                    const SizedBox(height: AppTokens.space24),
                    Semantics(
                      liveRegion: isSubmitting,
                      label: isSubmitting
                          ? localizations.submittingContestSemantics
                          : null,
                      child: FilledButton(
                        onPressed: state.canSubmit
                            ? context.read<ContestChargeCubit>().submit
                            : null,
                        child: isSubmitting
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                isFailure
                                    ? localizations.tryAgainAction
                                    : localizations.submitAction,
                              ),
                      ),
                    ),
                    const SizedBox(height: AppTokens.space24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ContestFailureBanner extends StatelessWidget {
  const _ContestFailureBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(AppTokens.radius12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.space16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.cloud_off_outlined,
                color: Theme.of(context).colorScheme.onErrorContainer,
              ),
              const SizedBox(width: AppTokens.space12),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
