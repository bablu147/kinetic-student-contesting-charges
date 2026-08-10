import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/contest_reason_validator.dart';

part 'contest_charge_cubit.freezed.dart';

enum SubmissionStatus { initial, editing, submitting, success, failure }

@freezed
abstract class ContestChargeState with _$ContestChargeState {
  const ContestChargeState._();

  const factory ContestChargeState({
    @Default(SubmissionStatus.initial) SubmissionStatus status,
    @Default('') String reason,
    Charge? charge,
    AppFailure? failure,
  }) = _ContestChargeState;

  bool get canSubmit =>
      reason.trim().length >= ContestReasonValidator.minimumLength &&
      status != SubmissionStatus.submitting &&
      status != SubmissionStatus.success;

  bool get isOptimisticallyContested =>
      status == SubmissionStatus.submitting ||
      status == SubmissionStatus.success;
}

final class ContestChargeCubit extends Cubit<ContestChargeState> {
  ContestChargeCubit(
    this._repository, {
    required this.chargeId,
    this.validator = const ContestReasonValidator(),
  }) : super(const ContestChargeState());

  final MaintenanceRepository _repository;
  final ContestReasonValidator validator;
  final String chargeId;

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
    emit(state.copyWith(status: SubmissionStatus.submitting, failure: null));
    try {
      final charge = await _repository.contestCharge(chargeId, state.reason);
      emit(
        state.copyWith(
          status: SubmissionStatus.success,
          reason: charge.contestReason ?? state.reason.trim(),
          charge: charge,
          failure: null,
        ),
      );
    } on AppFailure catch (failure) {
      emit(state.copyWith(status: SubmissionStatus.failure, failure: failure));
    } on Object catch (error) {
      emit(
        state.copyWith(
          status: SubmissionStatus.failure,
          failure: UnexpectedFailure(error),
        ),
      );
    }
  }
}
