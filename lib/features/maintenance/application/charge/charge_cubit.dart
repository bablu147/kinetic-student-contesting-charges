import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';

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
  ChargeCubit(this._repository, {required this.chargeId})
    : super(const ChargeState());

  final MaintenanceRepository _repository;
  final String chargeId;

  Future<void> load() async {
    emit(state.copyWith(status: ChargeViewStatus.loading, failure: null));
    try {
      final charge = await _repository.getCharge(chargeId);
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
    emit(state.copyWith(status: ChargeViewStatus.submitting, failure: null));
    try {
      final charge = await _repository.acceptCharge(chargeId);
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
}
