// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contest_charge_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContestChargeState {

 ContestChargeLoadStatus get loadStatus; SubmissionStatus get status; String get reason; Charge? get charge; AppFailure? get failure;
/// Create a copy of ContestChargeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContestChargeStateCopyWith<ContestChargeState> get copyWith => _$ContestChargeStateCopyWithImpl<ContestChargeState>(this as ContestChargeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContestChargeState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.status, status) || other.status == status)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.charge, charge) || other.charge == charge)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,status,reason,charge,failure);

@override
String toString() {
  return 'ContestChargeState(loadStatus: $loadStatus, status: $status, reason: $reason, charge: $charge, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ContestChargeStateCopyWith<$Res>  {
  factory $ContestChargeStateCopyWith(ContestChargeState value, $Res Function(ContestChargeState) _then) = _$ContestChargeStateCopyWithImpl;
@useResult
$Res call({
 ContestChargeLoadStatus loadStatus, SubmissionStatus status, String reason, Charge? charge, AppFailure? failure
});


$ChargeCopyWith<$Res>? get charge;

}
/// @nodoc
class _$ContestChargeStateCopyWithImpl<$Res>
    implements $ContestChargeStateCopyWith<$Res> {
  _$ContestChargeStateCopyWithImpl(this._self, this._then);

  final ContestChargeState _self;
  final $Res Function(ContestChargeState) _then;

/// Create a copy of ContestChargeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? status = null,Object? reason = null,Object? charge = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as ContestChargeLoadStatus,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SubmissionStatus,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,charge: freezed == charge ? _self.charge : charge // ignore: cast_nullable_to_non_nullable
as Charge?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}
/// Create a copy of ContestChargeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChargeCopyWith<$Res>? get charge {
    if (_self.charge == null) {
    return null;
  }

  return $ChargeCopyWith<$Res>(_self.charge!, (value) {
    return _then(_self.copyWith(charge: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContestChargeState].
extension ContestChargeStatePatterns on ContestChargeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContestChargeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContestChargeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContestChargeState value)  $default,){
final _that = this;
switch (_that) {
case _ContestChargeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContestChargeState value)?  $default,){
final _that = this;
switch (_that) {
case _ContestChargeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ContestChargeLoadStatus loadStatus,  SubmissionStatus status,  String reason,  Charge? charge,  AppFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContestChargeState() when $default != null:
return $default(_that.loadStatus,_that.status,_that.reason,_that.charge,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ContestChargeLoadStatus loadStatus,  SubmissionStatus status,  String reason,  Charge? charge,  AppFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _ContestChargeState():
return $default(_that.loadStatus,_that.status,_that.reason,_that.charge,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ContestChargeLoadStatus loadStatus,  SubmissionStatus status,  String reason,  Charge? charge,  AppFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _ContestChargeState() when $default != null:
return $default(_that.loadStatus,_that.status,_that.reason,_that.charge,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _ContestChargeState extends ContestChargeState {
  const _ContestChargeState({this.loadStatus = ContestChargeLoadStatus.initial, this.status = SubmissionStatus.initial, this.reason = '', this.charge, this.failure}): super._();
  

@override@JsonKey() final  ContestChargeLoadStatus loadStatus;
@override@JsonKey() final  SubmissionStatus status;
@override@JsonKey() final  String reason;
@override final  Charge? charge;
@override final  AppFailure? failure;

/// Create a copy of ContestChargeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContestChargeStateCopyWith<_ContestChargeState> get copyWith => __$ContestChargeStateCopyWithImpl<_ContestChargeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContestChargeState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.status, status) || other.status == status)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.charge, charge) || other.charge == charge)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,status,reason,charge,failure);

@override
String toString() {
  return 'ContestChargeState(loadStatus: $loadStatus, status: $status, reason: $reason, charge: $charge, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ContestChargeStateCopyWith<$Res> implements $ContestChargeStateCopyWith<$Res> {
  factory _$ContestChargeStateCopyWith(_ContestChargeState value, $Res Function(_ContestChargeState) _then) = __$ContestChargeStateCopyWithImpl;
@override @useResult
$Res call({
 ContestChargeLoadStatus loadStatus, SubmissionStatus status, String reason, Charge? charge, AppFailure? failure
});


@override $ChargeCopyWith<$Res>? get charge;

}
/// @nodoc
class __$ContestChargeStateCopyWithImpl<$Res>
    implements _$ContestChargeStateCopyWith<$Res> {
  __$ContestChargeStateCopyWithImpl(this._self, this._then);

  final _ContestChargeState _self;
  final $Res Function(_ContestChargeState) _then;

/// Create a copy of ContestChargeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? status = null,Object? reason = null,Object? charge = freezed,Object? failure = freezed,}) {
  return _then(_ContestChargeState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as ContestChargeLoadStatus,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SubmissionStatus,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,charge: freezed == charge ? _self.charge : charge // ignore: cast_nullable_to_non_nullable
as Charge?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}

/// Create a copy of ContestChargeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChargeCopyWith<$Res>? get charge {
    if (_self.charge == null) {
    return null;
  }

  return $ChargeCopyWith<$Res>(_self.charge!, (value) {
    return _then(_self.copyWith(charge: value));
  });
}
}

// dart format on
