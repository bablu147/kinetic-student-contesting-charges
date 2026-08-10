// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaintenanceTask {

 String get id; String get bookingId; String get category; String get notes; String get location; DateTime get raisedOn; MaintenanceTaskStatus get status;
/// Create a copy of MaintenanceTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceTaskCopyWith<MaintenanceTask> get copyWith => _$MaintenanceTaskCopyWithImpl<MaintenanceTask>(this as MaintenanceTask, _$identity);

  /// Serializes this MaintenanceTask to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceTask&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.location, location) || other.location == location)&&(identical(other.raisedOn, raisedOn) || other.raisedOn == raisedOn)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,category,notes,location,raisedOn,status);

@override
String toString() {
  return 'MaintenanceTask(id: $id, bookingId: $bookingId, category: $category, notes: $notes, location: $location, raisedOn: $raisedOn, status: $status)';
}


}

/// @nodoc
abstract mixin class $MaintenanceTaskCopyWith<$Res>  {
  factory $MaintenanceTaskCopyWith(MaintenanceTask value, $Res Function(MaintenanceTask) _then) = _$MaintenanceTaskCopyWithImpl;
@useResult
$Res call({
 String id, String bookingId, String category, String notes, String location, DateTime raisedOn, MaintenanceTaskStatus status
});




}
/// @nodoc
class _$MaintenanceTaskCopyWithImpl<$Res>
    implements $MaintenanceTaskCopyWith<$Res> {
  _$MaintenanceTaskCopyWithImpl(this._self, this._then);

  final MaintenanceTask _self;
  final $Res Function(MaintenanceTask) _then;

/// Create a copy of MaintenanceTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? category = null,Object? notes = null,Object? location = null,Object? raisedOn = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,raisedOn: null == raisedOn ? _self.raisedOn : raisedOn // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MaintenanceTaskStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceTask].
extension MaintenanceTaskPatterns on MaintenanceTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceTask value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceTask value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String bookingId,  String category,  String notes,  String location,  DateTime raisedOn,  MaintenanceTaskStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceTask() when $default != null:
return $default(_that.id,_that.bookingId,_that.category,_that.notes,_that.location,_that.raisedOn,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String bookingId,  String category,  String notes,  String location,  DateTime raisedOn,  MaintenanceTaskStatus status)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceTask():
return $default(_that.id,_that.bookingId,_that.category,_that.notes,_that.location,_that.raisedOn,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String bookingId,  String category,  String notes,  String location,  DateTime raisedOn,  MaintenanceTaskStatus status)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceTask() when $default != null:
return $default(_that.id,_that.bookingId,_that.category,_that.notes,_that.location,_that.raisedOn,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceTask implements MaintenanceTask {
  const _MaintenanceTask({required this.id, required this.bookingId, required this.category, required this.notes, required this.location, required this.raisedOn, required this.status});
  factory _MaintenanceTask.fromJson(Map<String, dynamic> json) => _$MaintenanceTaskFromJson(json);

@override final  String id;
@override final  String bookingId;
@override final  String category;
@override final  String notes;
@override final  String location;
@override final  DateTime raisedOn;
@override final  MaintenanceTaskStatus status;

/// Create a copy of MaintenanceTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceTaskCopyWith<_MaintenanceTask> get copyWith => __$MaintenanceTaskCopyWithImpl<_MaintenanceTask>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceTaskToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceTask&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.location, location) || other.location == location)&&(identical(other.raisedOn, raisedOn) || other.raisedOn == raisedOn)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,category,notes,location,raisedOn,status);

@override
String toString() {
  return 'MaintenanceTask(id: $id, bookingId: $bookingId, category: $category, notes: $notes, location: $location, raisedOn: $raisedOn, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceTaskCopyWith<$Res> implements $MaintenanceTaskCopyWith<$Res> {
  factory _$MaintenanceTaskCopyWith(_MaintenanceTask value, $Res Function(_MaintenanceTask) _then) = __$MaintenanceTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String bookingId, String category, String notes, String location, DateTime raisedOn, MaintenanceTaskStatus status
});




}
/// @nodoc
class __$MaintenanceTaskCopyWithImpl<$Res>
    implements _$MaintenanceTaskCopyWith<$Res> {
  __$MaintenanceTaskCopyWithImpl(this._self, this._then);

  final _MaintenanceTask _self;
  final $Res Function(_MaintenanceTask) _then;

/// Create a copy of MaintenanceTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? category = null,Object? notes = null,Object? location = null,Object? raisedOn = null,Object? status = null,}) {
  return _then(_MaintenanceTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,raisedOn: null == raisedOn ? _self.raisedOn : raisedOn // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MaintenanceTaskStatus,
  ));
}


}

// dart format on
