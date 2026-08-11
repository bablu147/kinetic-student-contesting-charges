// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'charge_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChargeState {

 ChargeViewStatus get status; Charge? get charge; AppFailure? get failure;
/// Create a copy of ChargeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChargeStateCopyWith<ChargeState> get copyWith => _$ChargeStateCopyWithImpl<ChargeState>(this as ChargeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChargeState&&(identical(other.status, status) || other.status == status)&&(identical(other.charge, charge) || other.charge == charge)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,charge,failure);

@override
String toString() {
  return 'ChargeState(status: $status, charge: $charge, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ChargeStateCopyWith<$Res>  {
  factory $ChargeStateCopyWith(ChargeState value, $Res Function(ChargeState) _then) = _$ChargeStateCopyWithImpl;
@useResult
$Res call({
 ChargeViewStatus status, Charge? charge, AppFailure? failure
});


$ChargeCopyWith<$Res>? get charge;

}
/// @nodoc
class _$ChargeStateCopyWithImpl<$Res>
    implements $ChargeStateCopyWith<$Res> {
  _$ChargeStateCopyWithImpl(this._self, this._then);

  final ChargeState _self;
  final $Res Function(ChargeState) _then;

/// Create a copy of ChargeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? charge = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChargeViewStatus,charge: freezed == charge ? _self.charge : charge // ignore: cast_nullable_to_non_nullable
as Charge?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}
/// Create a copy of ChargeState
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


/// Adds pattern-matching-related methods to [ChargeState].
extension ChargeStatePatterns on ChargeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChargeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChargeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChargeState value)  $default,){
final _that = this;
switch (_that) {
case _ChargeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChargeState value)?  $default,){
final _that = this;
switch (_that) {
case _ChargeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChargeViewStatus status,  Charge? charge,  AppFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChargeState() when $default != null:
return $default(_that.status,_that.charge,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChargeViewStatus status,  Charge? charge,  AppFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _ChargeState():
return $default(_that.status,_that.charge,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChargeViewStatus status,  Charge? charge,  AppFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _ChargeState() when $default != null:
return $default(_that.status,_that.charge,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _ChargeState implements ChargeState {
  const _ChargeState({this.status = ChargeViewStatus.initial, this.charge, this.failure});
  

@override@JsonKey() final  ChargeViewStatus status;
@override final  Charge? charge;
@override final  AppFailure? failure;

/// Create a copy of ChargeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChargeStateCopyWith<_ChargeState> get copyWith => __$ChargeStateCopyWithImpl<_ChargeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChargeState&&(identical(other.status, status) || other.status == status)&&(identical(other.charge, charge) || other.charge == charge)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,charge,failure);

@override
String toString() {
  return 'ChargeState(status: $status, charge: $charge, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ChargeStateCopyWith<$Res> implements $ChargeStateCopyWith<$Res> {
  factory _$ChargeStateCopyWith(_ChargeState value, $Res Function(_ChargeState) _then) = __$ChargeStateCopyWithImpl;
@override @useResult
$Res call({
 ChargeViewStatus status, Charge? charge, AppFailure? failure
});


@override $ChargeCopyWith<$Res>? get charge;

}
/// @nodoc
class __$ChargeStateCopyWithImpl<$Res>
    implements _$ChargeStateCopyWith<$Res> {
  __$ChargeStateCopyWithImpl(this._self, this._then);

  final _ChargeState _self;
  final $Res Function(_ChargeState) _then;

/// Create a copy of ChargeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? charge = freezed,Object? failure = freezed,}) {
  return _then(_ChargeState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChargeViewStatus,charge: freezed == charge ? _self.charge : charge // ignore: cast_nullable_to_non_nullable
as Charge?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}

/// Create a copy of ChargeState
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
