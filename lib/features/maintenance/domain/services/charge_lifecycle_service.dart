import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/contest_reason_validator.dart';

final class ChargeLifecycleService {
  const ChargeLifecycleService({
    this.reasonValidator = const ContestReasonValidator(),
  });

  final ContestReasonValidator reasonValidator;

  Charge accept(
    Charge charge, {
    required DateTime at,
    required TransitionSource source,
  }) {
    _requireOutstanding(charge, 'accept');
    return charge.copyWith(
      status: ChargeStatus.accepted,
      transitionedAt: at,
      transitionSource: source,
      contestReason: null,
    );
  }

  Charge contest(
    Charge charge, {
    required String reason,
    required DateTime at,
  }) {
    _requireOutstanding(charge, 'contest');
    if (!reasonValidator.isValid(reason)) {
      throw const InvalidContestReason();
    }
    return charge.copyWith(
      status: ChargeStatus.contested,
      transitionedAt: at,
      transitionSource: TransitionSource.student,
      contestReason: reason.trim(),
    );
  }

  Charge applyDeadline(Charge charge, {required DateTime now}) {
    if (charge.status != ChargeStatus.outstanding ||
        now.isBefore(charge.deadline)) {
      return charge;
    }
    return accept(charge, at: now, source: TransitionSource.deadline);
  }

  void _requireOutstanding(Charge charge, String attemptedAction) {
    if (charge.status != ChargeStatus.outstanding) {
      throw InvalidChargeTransition(
        chargeId: charge.id,
        from: charge.status,
        attemptedAction: attemptedAction,
      );
    }
  }
}
