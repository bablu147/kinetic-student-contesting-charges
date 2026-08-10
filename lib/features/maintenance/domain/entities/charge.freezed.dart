// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'charge.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Charge {

 String get id; String get bookingId; String? get inspectionId; ChargeType get type; String get item; String get notes; int get amountMinor; String get currencyCode; List<String> get evidenceAssetPaths; DateTime get raisedAt; int get gracePeriodDays; ChargeStatus get status; DateTime? get transitionedAt; TransitionSource? get transitionSource; String? get contestReason;
/// Create a copy of Charge
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChargeCopyWith<Charge> get copyWith => _$ChargeCopyWithImpl<Charge>(this as Charge, _$identity);

  /// Serializes this Charge to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Charge&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.inspectionId, inspectionId) || other.inspectionId == inspectionId)&&(identical(other.type, type) || other.type == type)&&(identical(other.item, item) || other.item == item)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&const DeepCollectionEquality().equals(other.evidenceAssetPaths, evidenceAssetPaths)&&(identical(other.raisedAt, raisedAt) || other.raisedAt == raisedAt)&&(identical(other.gracePeriodDays, gracePeriodDays) || other.gracePeriodDays == gracePeriodDays)&&(identical(other.status, status) || other.status == status)&&(identical(other.transitionedAt, transitionedAt) || other.transitionedAt == transitionedAt)&&(identical(other.transitionSource, transitionSource) || other.transitionSource == transitionSource)&&(identical(other.contestReason, contestReason) || other.contestReason == contestReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,inspectionId,type,item,notes,amountMinor,currencyCode,const DeepCollectionEquality().hash(evidenceAssetPaths),raisedAt,gracePeriodDays,status,transitionedAt,transitionSource,contestReason);

@override
String toString() {
  return 'Charge(id: $id, bookingId: $bookingId, inspectionId: $inspectionId, type: $type, item: $item, notes: $notes, amountMinor: $amountMinor, currencyCode: $currencyCode, evidenceAssetPaths: $evidenceAssetPaths, raisedAt: $raisedAt, gracePeriodDays: $gracePeriodDays, status: $status, transitionedAt: $transitionedAt, transitionSource: $transitionSource, contestReason: $contestReason)';
}


}

/// @nodoc
abstract mixin class $ChargeCopyWith<$Res>  {
  factory $ChargeCopyWith(Charge value, $Res Function(Charge) _then) = _$ChargeCopyWithImpl;
@useResult
$Res call({
 String id, String bookingId, String? inspectionId, ChargeType type, String item, String notes, int amountMinor, String currencyCode, List<String> evidenceAssetPaths, DateTime raisedAt, int gracePeriodDays, ChargeStatus status, DateTime? transitionedAt, TransitionSource? transitionSource, String? contestReason
});




}
/// @nodoc
class _$ChargeCopyWithImpl<$Res>
    implements $ChargeCopyWith<$Res> {
  _$ChargeCopyWithImpl(this._self, this._then);

  final Charge _self;
  final $Res Function(Charge) _then;

/// Create a copy of Charge
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? inspectionId = freezed,Object? type = null,Object? item = null,Object? notes = null,Object? amountMinor = null,Object? currencyCode = null,Object? evidenceAssetPaths = null,Object? raisedAt = null,Object? gracePeriodDays = null,Object? status = null,Object? transitionedAt = freezed,Object? transitionSource = freezed,Object? contestReason = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,inspectionId: freezed == inspectionId ? _self.inspectionId : inspectionId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ChargeType,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,evidenceAssetPaths: null == evidenceAssetPaths ? _self.evidenceAssetPaths : evidenceAssetPaths // ignore: cast_nullable_to_non_nullable
as List<String>,raisedAt: null == raisedAt ? _self.raisedAt : raisedAt // ignore: cast_nullable_to_non_nullable
as DateTime,gracePeriodDays: null == gracePeriodDays ? _self.gracePeriodDays : gracePeriodDays // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChargeStatus,transitionedAt: freezed == transitionedAt ? _self.transitionedAt : transitionedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,transitionSource: freezed == transitionSource ? _self.transitionSource : transitionSource // ignore: cast_nullable_to_non_nullable
as TransitionSource?,contestReason: freezed == contestReason ? _self.contestReason : contestReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Charge].
extension ChargePatterns on Charge {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Charge value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Charge() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Charge value)  $default,){
final _that = this;
switch (_that) {
case _Charge():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Charge value)?  $default,){
final _that = this;
switch (_that) {
case _Charge() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String bookingId,  String? inspectionId,  ChargeType type,  String item,  String notes,  int amountMinor,  String currencyCode,  List<String> evidenceAssetPaths,  DateTime raisedAt,  int gracePeriodDays,  ChargeStatus status,  DateTime? transitionedAt,  TransitionSource? transitionSource,  String? contestReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Charge() when $default != null:
return $default(_that.id,_that.bookingId,_that.inspectionId,_that.type,_that.item,_that.notes,_that.amountMinor,_that.currencyCode,_that.evidenceAssetPaths,_that.raisedAt,_that.gracePeriodDays,_that.status,_that.transitionedAt,_that.transitionSource,_that.contestReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String bookingId,  String? inspectionId,  ChargeType type,  String item,  String notes,  int amountMinor,  String currencyCode,  List<String> evidenceAssetPaths,  DateTime raisedAt,  int gracePeriodDays,  ChargeStatus status,  DateTime? transitionedAt,  TransitionSource? transitionSource,  String? contestReason)  $default,) {final _that = this;
switch (_that) {
case _Charge():
return $default(_that.id,_that.bookingId,_that.inspectionId,_that.type,_that.item,_that.notes,_that.amountMinor,_that.currencyCode,_that.evidenceAssetPaths,_that.raisedAt,_that.gracePeriodDays,_that.status,_that.transitionedAt,_that.transitionSource,_that.contestReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String bookingId,  String? inspectionId,  ChargeType type,  String item,  String notes,  int amountMinor,  String currencyCode,  List<String> evidenceAssetPaths,  DateTime raisedAt,  int gracePeriodDays,  ChargeStatus status,  DateTime? transitionedAt,  TransitionSource? transitionSource,  String? contestReason)?  $default,) {final _that = this;
switch (_that) {
case _Charge() when $default != null:
return $default(_that.id,_that.bookingId,_that.inspectionId,_that.type,_that.item,_that.notes,_that.amountMinor,_that.currencyCode,_that.evidenceAssetPaths,_that.raisedAt,_that.gracePeriodDays,_that.status,_that.transitionedAt,_that.transitionSource,_that.contestReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Charge extends Charge {
  const _Charge({required this.id, required this.bookingId, this.inspectionId, required this.type, required this.item, required this.notes, required this.amountMinor, required this.currencyCode, final  List<String> evidenceAssetPaths = const <String>[], required this.raisedAt, this.gracePeriodDays = 30, required this.status, this.transitionedAt, this.transitionSource, this.contestReason}): _evidenceAssetPaths = evidenceAssetPaths,super._();
  factory _Charge.fromJson(Map<String, dynamic> json) => _$ChargeFromJson(json);

@override final  String id;
@override final  String bookingId;
@override final  String? inspectionId;
@override final  ChargeType type;
@override final  String item;
@override final  String notes;
@override final  int amountMinor;
@override final  String currencyCode;
 final  List<String> _evidenceAssetPaths;
@override@JsonKey() List<String> get evidenceAssetPaths {
  if (_evidenceAssetPaths is EqualUnmodifiableListView) return _evidenceAssetPaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evidenceAssetPaths);
}

@override final  DateTime raisedAt;
@override@JsonKey() final  int gracePeriodDays;
@override final  ChargeStatus status;
@override final  DateTime? transitionedAt;
@override final  TransitionSource? transitionSource;
@override final  String? contestReason;

/// Create a copy of Charge
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChargeCopyWith<_Charge> get copyWith => __$ChargeCopyWithImpl<_Charge>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChargeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Charge&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.inspectionId, inspectionId) || other.inspectionId == inspectionId)&&(identical(other.type, type) || other.type == type)&&(identical(other.item, item) || other.item == item)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&const DeepCollectionEquality().equals(other._evidenceAssetPaths, _evidenceAssetPaths)&&(identical(other.raisedAt, raisedAt) || other.raisedAt == raisedAt)&&(identical(other.gracePeriodDays, gracePeriodDays) || other.gracePeriodDays == gracePeriodDays)&&(identical(other.status, status) || other.status == status)&&(identical(other.transitionedAt, transitionedAt) || other.transitionedAt == transitionedAt)&&(identical(other.transitionSource, transitionSource) || other.transitionSource == transitionSource)&&(identical(other.contestReason, contestReason) || other.contestReason == contestReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,inspectionId,type,item,notes,amountMinor,currencyCode,const DeepCollectionEquality().hash(_evidenceAssetPaths),raisedAt,gracePeriodDays,status,transitionedAt,transitionSource,contestReason);

@override
String toString() {
  return 'Charge(id: $id, bookingId: $bookingId, inspectionId: $inspectionId, type: $type, item: $item, notes: $notes, amountMinor: $amountMinor, currencyCode: $currencyCode, evidenceAssetPaths: $evidenceAssetPaths, raisedAt: $raisedAt, gracePeriodDays: $gracePeriodDays, status: $status, transitionedAt: $transitionedAt, transitionSource: $transitionSource, contestReason: $contestReason)';
}


}

/// @nodoc
abstract mixin class _$ChargeCopyWith<$Res> implements $ChargeCopyWith<$Res> {
  factory _$ChargeCopyWith(_Charge value, $Res Function(_Charge) _then) = __$ChargeCopyWithImpl;
@override @useResult
$Res call({
 String id, String bookingId, String? inspectionId, ChargeType type, String item, String notes, int amountMinor, String currencyCode, List<String> evidenceAssetPaths, DateTime raisedAt, int gracePeriodDays, ChargeStatus status, DateTime? transitionedAt, TransitionSource? transitionSource, String? contestReason
});




}
/// @nodoc
class __$ChargeCopyWithImpl<$Res>
    implements _$ChargeCopyWith<$Res> {
  __$ChargeCopyWithImpl(this._self, this._then);

  final _Charge _self;
  final $Res Function(_Charge) _then;

/// Create a copy of Charge
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? inspectionId = freezed,Object? type = null,Object? item = null,Object? notes = null,Object? amountMinor = null,Object? currencyCode = null,Object? evidenceAssetPaths = null,Object? raisedAt = null,Object? gracePeriodDays = null,Object? status = null,Object? transitionedAt = freezed,Object? transitionSource = freezed,Object? contestReason = freezed,}) {
  return _then(_Charge(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,inspectionId: freezed == inspectionId ? _self.inspectionId : inspectionId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ChargeType,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,evidenceAssetPaths: null == evidenceAssetPaths ? _self._evidenceAssetPaths : evidenceAssetPaths // ignore: cast_nullable_to_non_nullable
as List<String>,raisedAt: null == raisedAt ? _self.raisedAt : raisedAt // ignore: cast_nullable_to_non_nullable
as DateTime,gracePeriodDays: null == gracePeriodDays ? _self.gracePeriodDays : gracePeriodDays // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChargeStatus,transitionedAt: freezed == transitionedAt ? _self.transitionedAt : transitionedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,transitionSource: freezed == transitionSource ? _self.transitionSource : transitionSource // ignore: cast_nullable_to_non_nullable
as TransitionSource?,contestReason: freezed == contestReason ? _self.contestReason : contestReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
