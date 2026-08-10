// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MaintenanceState {

 ViewStatus get status; MaintenanceSnapshot? get snapshot; String? get selectedBookingId; MaintenanceTab get selectedTab; MaintenanceConfirmation get confirmation; AppFailure? get failure;
/// Create a copy of MaintenanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceStateCopyWith<MaintenanceState> get copyWith => _$MaintenanceStateCopyWithImpl<MaintenanceState>(this as MaintenanceState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceState&&(identical(other.status, status) || other.status == status)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.selectedBookingId, selectedBookingId) || other.selectedBookingId == selectedBookingId)&&(identical(other.selectedTab, selectedTab) || other.selectedTab == selectedTab)&&(identical(other.confirmation, confirmation) || other.confirmation == confirmation)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,snapshot,selectedBookingId,selectedTab,confirmation,failure);

@override
String toString() {
  return 'MaintenanceState(status: $status, snapshot: $snapshot, selectedBookingId: $selectedBookingId, selectedTab: $selectedTab, confirmation: $confirmation, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MaintenanceStateCopyWith<$Res>  {
  factory $MaintenanceStateCopyWith(MaintenanceState value, $Res Function(MaintenanceState) _then) = _$MaintenanceStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, MaintenanceSnapshot? snapshot, String? selectedBookingId, MaintenanceTab selectedTab, MaintenanceConfirmation confirmation, AppFailure? failure
});


$MaintenanceSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class _$MaintenanceStateCopyWithImpl<$Res>
    implements $MaintenanceStateCopyWith<$Res> {
  _$MaintenanceStateCopyWithImpl(this._self, this._then);

  final MaintenanceState _self;
  final $Res Function(MaintenanceState) _then;

/// Create a copy of MaintenanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? snapshot = freezed,Object? selectedBookingId = freezed,Object? selectedTab = null,Object? confirmation = null,Object? failure = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as MaintenanceSnapshot?,selectedBookingId: freezed == selectedBookingId ? _self.selectedBookingId : selectedBookingId // ignore: cast_nullable_to_non_nullable
as String?,selectedTab: null == selectedTab ? _self.selectedTab : selectedTab // ignore: cast_nullable_to_non_nullable
as MaintenanceTab,confirmation: null == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as MaintenanceConfirmation,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}
/// Create a copy of MaintenanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaintenanceSnapshotCopyWith<$Res>? get snapshot {
    if (_self.snapshot == null) {
    return null;
  }

  return $MaintenanceSnapshotCopyWith<$Res>(_self.snapshot!, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [MaintenanceState].
extension MaintenanceStatePatterns on MaintenanceState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceState value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceState value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  MaintenanceSnapshot? snapshot,  String? selectedBookingId,  MaintenanceTab selectedTab,  MaintenanceConfirmation confirmation,  AppFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceState() when $default != null:
return $default(_that.status,_that.snapshot,_that.selectedBookingId,_that.selectedTab,_that.confirmation,_that.failure);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  MaintenanceSnapshot? snapshot,  String? selectedBookingId,  MaintenanceTab selectedTab,  MaintenanceConfirmation confirmation,  AppFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceState():
return $default(_that.status,_that.snapshot,_that.selectedBookingId,_that.selectedTab,_that.confirmation,_that.failure);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  MaintenanceSnapshot? snapshot,  String? selectedBookingId,  MaintenanceTab selectedTab,  MaintenanceConfirmation confirmation,  AppFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceState() when $default != null:
return $default(_that.status,_that.snapshot,_that.selectedBookingId,_that.selectedTab,_that.confirmation,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _MaintenanceState implements MaintenanceState {
  const _MaintenanceState({this.status = ViewStatus.initial, this.snapshot, this.selectedBookingId, this.selectedTab = MaintenanceTab.open, this.confirmation = MaintenanceConfirmation.none, this.failure});
  

@override@JsonKey() final  ViewStatus status;
@override final  MaintenanceSnapshot? snapshot;
@override final  String? selectedBookingId;
@override@JsonKey() final  MaintenanceTab selectedTab;
@override@JsonKey() final  MaintenanceConfirmation confirmation;
@override final  AppFailure? failure;

/// Create a copy of MaintenanceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceStateCopyWith<_MaintenanceState> get copyWith => __$MaintenanceStateCopyWithImpl<_MaintenanceState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceState&&(identical(other.status, status) || other.status == status)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.selectedBookingId, selectedBookingId) || other.selectedBookingId == selectedBookingId)&&(identical(other.selectedTab, selectedTab) || other.selectedTab == selectedTab)&&(identical(other.confirmation, confirmation) || other.confirmation == confirmation)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,snapshot,selectedBookingId,selectedTab,confirmation,failure);

@override
String toString() {
  return 'MaintenanceState(status: $status, snapshot: $snapshot, selectedBookingId: $selectedBookingId, selectedTab: $selectedTab, confirmation: $confirmation, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceStateCopyWith<$Res> implements $MaintenanceStateCopyWith<$Res> {
  factory _$MaintenanceStateCopyWith(_MaintenanceState value, $Res Function(_MaintenanceState) _then) = __$MaintenanceStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, MaintenanceSnapshot? snapshot, String? selectedBookingId, MaintenanceTab selectedTab, MaintenanceConfirmation confirmation, AppFailure? failure
});


@override $MaintenanceSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class __$MaintenanceStateCopyWithImpl<$Res>
    implements _$MaintenanceStateCopyWith<$Res> {
  __$MaintenanceStateCopyWithImpl(this._self, this._then);

  final _MaintenanceState _self;
  final $Res Function(_MaintenanceState) _then;

/// Create a copy of MaintenanceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? snapshot = freezed,Object? selectedBookingId = freezed,Object? selectedTab = null,Object? confirmation = null,Object? failure = freezed,}) {
  return _then(_MaintenanceState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as MaintenanceSnapshot?,selectedBookingId: freezed == selectedBookingId ? _self.selectedBookingId : selectedBookingId // ignore: cast_nullable_to_non_nullable
as String?,selectedTab: null == selectedTab ? _self.selectedTab : selectedTab // ignore: cast_nullable_to_non_nullable
as MaintenanceTab,confirmation: null == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as MaintenanceConfirmation,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}

/// Create a copy of MaintenanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaintenanceSnapshotCopyWith<$Res>? get snapshot {
    if (_self.snapshot == null) {
    return null;
  }

  return $MaintenanceSnapshotCopyWith<$Res>(_self.snapshot!, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}

// dart format on
