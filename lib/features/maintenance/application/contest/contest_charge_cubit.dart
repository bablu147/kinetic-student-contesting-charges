import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/contest_reason_validator.dart';

part 'contest_charge_cubit.freezed.dart';

enum SubmissionStatus { initial, editing, submitting, success, failure }

enum ContestChargeLoadStatus {
  initial,
  loading,
  eligible,
  ineligible,
  notFound,
  failure,
}

@freezed
abstract class ContestChargeState with _$ContestChargeState {
  const ContestChargeState._();

  const factory ContestChargeState({
    @Default(ContestChargeLoadStatus.initial)
    ContestChargeLoadStatus loadStatus,
    @Default(SubmissionStatus.initial) SubmissionStatus status,
    @Default('') String reason,
    Charge? charge,
    AppFailure? failure,
  }) = _ContestChargeState;

  bool get canSubmit =>
      loadStatus == ContestChargeLoadStatus.eligible &&
      reason.trim().length >= ContestReasonValidator.minimumLength &&
      status != SubmissionStatus.submitting &&
      status != SubmissionStatus.success;

  bool get isOptimisticallyContested =>
      status == SubmissionStatus.submitting &&
      charge?.status == ChargeStatus.contested;
}

final class ContestChargeCubit extends Cubit<ContestChargeState> {
  ContestChargeCubit(
    this._repository, {
    required this.chargeId,
    this.validator = const ContestReasonValidator(),
    AnalyticsService? analytics,
    this.clock = const SystemClock(),
  }) : _analytics = analytics ?? const NoopAnalyticsService(),
       super(const ContestChargeState());

  final MaintenanceRepository _repository;
  final AnalyticsService _analytics;
  final AppClock clock;
  final ContestReasonValidator validator;
  final String chargeId;

  Future<void> load() async {
    emit(
      state.copyWith(
        loadStatus: ContestChargeLoadStatus.loading,
        failure: null,
      ),
    );
    try {
      final snapshot = await _repository.load();
      final charge = snapshot.findChargeById(chargeId);
      if (charge == null) throw ChargeNotFoundFailure(chargeId);
      final eligible =
          charge.status == ChargeStatus.outstanding &&
          clock.now().isBefore(charge.deadline);
      emit(
        state.copyWith(
          loadStatus: eligible
              ? ContestChargeLoadStatus.eligible
              : ContestChargeLoadStatus.ineligible,
          charge: charge,
          failure: null,
        ),
      );
    } on ChargeNotFoundFailure catch (failure) {
      emit(
        state.copyWith(
          loadStatus: ContestChargeLoadStatus.notFound,
          failure: failure,
        ),
      );
    } on AppFailure catch (failure) {
      emit(
        state.copyWith(
          loadStatus: ContestChargeLoadStatus.failure,
          failure: failure,
        ),
      );
    } on Object catch (error) {
      emit(
        state.copyWith(
          loadStatus: ContestChargeLoadStatus.failure,
          failure: UnexpectedFailure(error),
        ),
      );
    }
  }

  void reasonChanged(String reason) {
    if (state.status == SubmissionStatus.submitting ||
        state.status == SubmissionStatus.success) {
      return;
    }
    emit(
      state.copyWith(
        status: SubmissionStatus.editing,
        reason: reason,
        failure: null,
      ),
    );
  }

  Future<void> submit() async {
    if (!validator.isValid(state.reason) || !state.canSubmit) return;
    final original = state.charge!;
    final trimmedReason = state.reason.trim();
    if (state.status == SubmissionStatus.failure) {
      await _track(
        AnalyticsEventType.retryRequested,
        bookingId: original.bookingId,
      );
    }
    final optimistic = original.copyWith(
      status: ChargeStatus.contested,
      contestReason: trimmedReason,
      transitionedAt: clock.now(),
      transitionSource: TransitionSource.student,
    );
    emit(
      state.copyWith(
        status: SubmissionStatus.submitting,
        charge: optimistic,
        failure: null,
      ),
    );
    try {
      final charge = await _repository.contestCharge(chargeId, trimmedReason);
      await _track(
        AnalyticsEventType.chargeContested,
        bookingId: charge.bookingId,
      );
      emit(
        state.copyWith(
          status: SubmissionStatus.success,
          reason: charge.contestReason ?? state.reason.trim(),
          charge: charge,
          failure: null,
        ),
      );
    } on AppFailure catch (failure) {
      emit(
        state.copyWith(
          status: SubmissionStatus.failure,
          charge: original,
          failure: failure,
        ),
      );
    } on Object catch (error) {
      emit(
        state.copyWith(
          status: SubmissionStatus.failure,
          charge: original,
          failure: UnexpectedFailure(error),
        ),
      );
    }
  }

  Future<void> _track(
    AnalyticsEventType type, {
    required String? bookingId,
  }) async {
    try {
      await _analytics.track(
        AnalyticsEvent(
          type: type,
          chargeId: chargeId,
          bookingId: bookingId,
          occurredAt: clock.now(),
          sourceRoute: '/charges/$chargeId/contest',
        ),
      );
    } on Object {
      // Analytics must never interrupt a charge decision.
    }
  }
}
