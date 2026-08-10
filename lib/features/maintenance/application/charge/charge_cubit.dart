import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';

part 'charge_cubit.freezed.dart';

enum ChargeViewStatus { initial, loading, ready, submitting, success, failure }

@freezed
abstract class ChargeState with _$ChargeState {
  const factory ChargeState({
    @Default(ChargeViewStatus.initial) ChargeViewStatus status,
    Charge? charge,
    AppFailure? failure,
  }) = _ChargeState;
}

final class ChargeCubit extends Cubit<ChargeState> {
  ChargeCubit(
    this._repository, {
    required this.chargeId,
    AnalyticsService? analytics,
    this.clock = const SystemClock(),
  }) : _analytics = analytics ?? const NoopAnalyticsService(),
       super(const ChargeState());

  final MaintenanceRepository _repository;
  final AnalyticsService _analytics;
  final AppClock clock;
  final String chargeId;

  Future<void> load() async {
    if (state.status == ChargeViewStatus.failure) {
      await _track(
        AnalyticsEventType.retryRequested,
        bookingId: state.charge?.bookingId,
      );
    }
    emit(state.copyWith(status: ChargeViewStatus.loading, failure: null));
    try {
      final charge = await _repository.getCharge(chargeId);
      await _track(
        AnalyticsEventType.chargeViewed,
        bookingId: charge.bookingId,
      );
      emit(
        state.copyWith(
          status: ChargeViewStatus.ready,
          charge: charge,
          failure: null,
        ),
      );
    } on AppFailure catch (failure) {
      emit(state.copyWith(status: ChargeViewStatus.failure, failure: failure));
    } on Object catch (error) {
      emit(
        state.copyWith(
          status: ChargeViewStatus.failure,
          failure: UnexpectedFailure(error),
        ),
      );
    }
  }

  Future<void> accept() async {
    if (state.status == ChargeViewStatus.submitting ||
        state.status == ChargeViewStatus.success ||
        state.charge == null) {
      return;
    }
    final wasRetry = state.status == ChargeViewStatus.failure;
    if (wasRetry) {
      await _track(
        AnalyticsEventType.retryRequested,
        bookingId: state.charge?.bookingId,
      );
    }
    emit(state.copyWith(status: ChargeViewStatus.submitting, failure: null));
    try {
      final charge = await _repository.acceptCharge(chargeId);
      await _track(
        AnalyticsEventType.chargeAccepted,
        bookingId: charge.bookingId,
      );
      emit(
        state.copyWith(
          status: ChargeViewStatus.success,
          charge: charge,
          failure: null,
        ),
      );
    } on AppFailure catch (failure) {
      emit(state.copyWith(status: ChargeViewStatus.failure, failure: failure));
    } on Object catch (error) {
      emit(
        state.copyWith(
          status: ChargeViewStatus.failure,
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
          sourceRoute: '/charges/$chargeId',
        ),
      );
    } on Object {
      // Analytics must never interrupt a charge decision.
    }
  }
}
