import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_snapshot.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';

part 'maintenance_bloc.freezed.dart';

enum ViewStatus { initial, loading, success, failure }

enum MaintenanceTab { open, history }

enum MaintenanceConfirmation { none, accepted, contested }

sealed class MaintenanceEvent {
  const MaintenanceEvent();
}

final class MaintenanceStarted extends MaintenanceEvent {
  const MaintenanceStarted();
}

final class MaintenanceRefreshRequested extends MaintenanceEvent {
  const MaintenanceRefreshRequested();
}

final class MaintenanceBookingSelected extends MaintenanceEvent {
  const MaintenanceBookingSelected(this.bookingId);

  final String bookingId;
}

final class MaintenanceTabSelected extends MaintenanceEvent {
  const MaintenanceTabSelected(this.tab);

  final MaintenanceTab tab;
}

final class MaintenanceConfirmationCleared extends MaintenanceEvent {
  const MaintenanceConfirmationCleared();
}

final class _MaintenanceSnapshotReceived extends MaintenanceEvent {
  const _MaintenanceSnapshotReceived(this.snapshot);

  final MaintenanceSnapshot snapshot;
}

@freezed
abstract class MaintenanceState with _$MaintenanceState {
  const factory MaintenanceState({
    @Default(ViewStatus.initial) ViewStatus status,
    MaintenanceSnapshot? snapshot,
    String? selectedBookingId,
    @Default(MaintenanceTab.open) MaintenanceTab selectedTab,
    @Default(MaintenanceConfirmation.none) MaintenanceConfirmation confirmation,
    AppFailure? failure,
  }) = _MaintenanceState;
}

final class MaintenanceBloc extends Bloc<MaintenanceEvent, MaintenanceState> {
  MaintenanceBloc(this._repository) : super(const MaintenanceState()) {
    on<MaintenanceStarted>(_onStarted);
    on<MaintenanceRefreshRequested>(_onRefreshRequested);
    on<MaintenanceBookingSelected>(_onBookingSelected);
    on<MaintenanceTabSelected>(_onTabSelected);
    on<MaintenanceConfirmationCleared>(_onConfirmationCleared);
    on<_MaintenanceSnapshotReceived>(_onSnapshotReceived);
  }

  final MaintenanceRepository _repository;
  StreamSubscription<MaintenanceSnapshot>? _subscription;

  Future<void> _onStarted(
    MaintenanceStarted event,
    Emitter<MaintenanceState> emit,
  ) async {
    emit(state.copyWith(status: ViewStatus.loading, failure: null));
    try {
      final snapshot = await _repository.load();
      emit(
        state.copyWith(
          status: ViewStatus.success,
          snapshot: snapshot,
          selectedBookingId: snapshot.bookings.firstOrNull?.id,
          failure: null,
        ),
      );
      await _subscription?.cancel();
      _subscription = _repository.watchSnapshot().listen(
        (snapshot) => add(_MaintenanceSnapshotReceived(snapshot)),
      );
    } on AppFailure catch (failure) {
      emit(state.copyWith(status: ViewStatus.failure, failure: failure));
    } on Object catch (error) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          failure: UnexpectedFailure(error),
        ),
      );
    }
  }

  Future<void> _onRefreshRequested(
    MaintenanceRefreshRequested event,
    Emitter<MaintenanceState> emit,
  ) async {
    try {
      final snapshot = await _repository.load();
      _applySnapshot(snapshot, emit);
    } on AppFailure catch (failure) {
      emit(state.copyWith(status: ViewStatus.failure, failure: failure));
    } on Object catch (error) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          failure: UnexpectedFailure(error),
        ),
      );
    }
  }

  void _onBookingSelected(
    MaintenanceBookingSelected event,
    Emitter<MaintenanceState> emit,
  ) {
    final exists = state.snapshot?.findBookingById(event.bookingId) != null;
    if (exists) emit(state.copyWith(selectedBookingId: event.bookingId));
  }

  void _onTabSelected(
    MaintenanceTabSelected event,
    Emitter<MaintenanceState> emit,
  ) {
    emit(state.copyWith(selectedTab: event.tab));
  }

  void _onConfirmationCleared(
    MaintenanceConfirmationCleared event,
    Emitter<MaintenanceState> emit,
  ) {
    emit(state.copyWith(confirmation: MaintenanceConfirmation.none));
  }

  void _onSnapshotReceived(
    _MaintenanceSnapshotReceived event,
    Emitter<MaintenanceState> emit,
  ) {
    if (event.snapshot == state.snapshot) return;
    _applySnapshot(event.snapshot, emit);
  }

  void _applySnapshot(
    MaintenanceSnapshot snapshot,
    Emitter<MaintenanceState> emit,
  ) {
    final selectedStillExists =
        state.selectedBookingId != null &&
        snapshot.findBookingById(state.selectedBookingId!) != null;
    emit(
      state.copyWith(
        status: ViewStatus.success,
        snapshot: snapshot,
        selectedBookingId: selectedStillExists
            ? state.selectedBookingId
            : snapshot.bookings.firstOrNull?.id,
        confirmation: _transitionConfirmation(state.snapshot, snapshot),
        failure: null,
      ),
    );
  }

  MaintenanceConfirmation _transitionConfirmation(
    MaintenanceSnapshot? previous,
    MaintenanceSnapshot next,
  ) {
    if (previous == null) return MaintenanceConfirmation.none;
    for (final charge in next.charges) {
      final oldStatus = previous.findChargeById(charge.id)?.status;
      if (oldStatus == charge.status) continue;
      if (charge.status == ChargeStatus.accepted) {
        return MaintenanceConfirmation.accepted;
      }
      if (charge.status == ChargeStatus.contested) {
        return MaintenanceConfirmation.contested;
      }
    }
    return MaintenanceConfirmation.none;
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    await super.close();
  }
}
