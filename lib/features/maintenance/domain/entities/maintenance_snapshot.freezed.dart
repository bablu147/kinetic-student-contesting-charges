// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaintenanceSnapshot {

 List<Booking> get bookings; List<InventoryReport> get inventoryReports; List<Inspection> get inspections; List<MaintenanceTask> get tasks; List<Charge> get charges;
/// Create a copy of MaintenanceSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceSnapshotCopyWith<MaintenanceSnapshot> get copyWith => _$MaintenanceSnapshotCopyWithImpl<MaintenanceSnapshot>(this as MaintenanceSnapshot, _$identity);

  /// Serializes this MaintenanceSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceSnapshot&&const DeepCollectionEquality().equals(other.bookings, bookings)&&const DeepCollectionEquality().equals(other.inventoryReports, inventoryReports)&&const DeepCollectionEquality().equals(other.inspections, inspections)&&const DeepCollectionEquality().equals(other.tasks, tasks)&&const DeepCollectionEquality().equals(other.charges, charges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bookings),const DeepCollectionEquality().hash(inventoryReports),const DeepCollectionEquality().hash(inspections),const DeepCollectionEquality().hash(tasks),const DeepCollectionEquality().hash(charges));

@override
String toString() {
  return 'MaintenanceSnapshot(bookings: $bookings, inventoryReports: $inventoryReports, inspections: $inspections, tasks: $tasks, charges: $charges)';
}


}

/// @nodoc
abstract mixin class $MaintenanceSnapshotCopyWith<$Res>  {
  factory $MaintenanceSnapshotCopyWith(MaintenanceSnapshot value, $Res Function(MaintenanceSnapshot) _then) = _$MaintenanceSnapshotCopyWithImpl;
@useResult
$Res call({
 List<Booking> bookings, List<InventoryReport> inventoryReports, List<Inspection> inspections, List<MaintenanceTask> tasks, List<Charge> charges
});




}
/// @nodoc
class _$MaintenanceSnapshotCopyWithImpl<$Res>
    implements $MaintenanceSnapshotCopyWith<$Res> {
  _$MaintenanceSnapshotCopyWithImpl(this._self, this._then);

  final MaintenanceSnapshot _self;
  final $Res Function(MaintenanceSnapshot) _then;

/// Create a copy of MaintenanceSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookings = null,Object? inventoryReports = null,Object? inspections = null,Object? tasks = null,Object? charges = null,}) {
  return _then(_self.copyWith(
bookings: null == bookings ? _self.bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<Booking>,inventoryReports: null == inventoryReports ? _self.inventoryReports : inventoryReports // ignore: cast_nullable_to_non_nullable
as List<InventoryReport>,inspections: null == inspections ? _self.inspections : inspections // ignore: cast_nullable_to_non_nullable
as List<Inspection>,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<MaintenanceTask>,charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<Charge>,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceSnapshot].
extension MaintenanceSnapshotPatterns on MaintenanceSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Booking> bookings,  List<InventoryReport> inventoryReports,  List<Inspection> inspections,  List<MaintenanceTask> tasks,  List<Charge> charges)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceSnapshot() when $default != null:
return $default(_that.bookings,_that.inventoryReports,_that.inspections,_that.tasks,_that.charges);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Booking> bookings,  List<InventoryReport> inventoryReports,  List<Inspection> inspections,  List<MaintenanceTask> tasks,  List<Charge> charges)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceSnapshot():
return $default(_that.bookings,_that.inventoryReports,_that.inspections,_that.tasks,_that.charges);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Booking> bookings,  List<InventoryReport> inventoryReports,  List<Inspection> inspections,  List<MaintenanceTask> tasks,  List<Charge> charges)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceSnapshot() when $default != null:
return $default(_that.bookings,_that.inventoryReports,_that.inspections,_that.tasks,_that.charges);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceSnapshot extends MaintenanceSnapshot {
  const _MaintenanceSnapshot({final  List<Booking> bookings = const <Booking>[], final  List<InventoryReport> inventoryReports = const <InventoryReport>[], final  List<Inspection> inspections = const <Inspection>[], final  List<MaintenanceTask> tasks = const <MaintenanceTask>[], final  List<Charge> charges = const <Charge>[]}): _bookings = bookings,_inventoryReports = inventoryReports,_inspections = inspections,_tasks = tasks,_charges = charges,super._();
  factory _MaintenanceSnapshot.fromJson(Map<String, dynamic> json) => _$MaintenanceSnapshotFromJson(json);

 final  List<Booking> _bookings;
@override@JsonKey() List<Booking> get bookings {
  if (_bookings is EqualUnmodifiableListView) return _bookings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookings);
}

 final  List<InventoryReport> _inventoryReports;
@override@JsonKey() List<InventoryReport> get inventoryReports {
  if (_inventoryReports is EqualUnmodifiableListView) return _inventoryReports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inventoryReports);
}

 final  List<Inspection> _inspections;
@override@JsonKey() List<Inspection> get inspections {
  if (_inspections is EqualUnmodifiableListView) return _inspections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inspections);
}

 final  List<MaintenanceTask> _tasks;
@override@JsonKey() List<MaintenanceTask> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

 final  List<Charge> _charges;
@override@JsonKey() List<Charge> get charges {
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_charges);
}


/// Create a copy of MaintenanceSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceSnapshotCopyWith<_MaintenanceSnapshot> get copyWith => __$MaintenanceSnapshotCopyWithImpl<_MaintenanceSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceSnapshot&&const DeepCollectionEquality().equals(other._bookings, _bookings)&&const DeepCollectionEquality().equals(other._inventoryReports, _inventoryReports)&&const DeepCollectionEquality().equals(other._inspections, _inspections)&&const DeepCollectionEquality().equals(other._tasks, _tasks)&&const DeepCollectionEquality().equals(other._charges, _charges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookings),const DeepCollectionEquality().hash(_inventoryReports),const DeepCollectionEquality().hash(_inspections),const DeepCollectionEquality().hash(_tasks),const DeepCollectionEquality().hash(_charges));

@override
String toString() {
  return 'MaintenanceSnapshot(bookings: $bookings, inventoryReports: $inventoryReports, inspections: $inspections, tasks: $tasks, charges: $charges)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceSnapshotCopyWith<$Res> implements $MaintenanceSnapshotCopyWith<$Res> {
  factory _$MaintenanceSnapshotCopyWith(_MaintenanceSnapshot value, $Res Function(_MaintenanceSnapshot) _then) = __$MaintenanceSnapshotCopyWithImpl;
@override @useResult
$Res call({
 List<Booking> bookings, List<InventoryReport> inventoryReports, List<Inspection> inspections, List<MaintenanceTask> tasks, List<Charge> charges
});




}
/// @nodoc
class __$MaintenanceSnapshotCopyWithImpl<$Res>
    implements _$MaintenanceSnapshotCopyWith<$Res> {
  __$MaintenanceSnapshotCopyWithImpl(this._self, this._then);

  final _MaintenanceSnapshot _self;
  final $Res Function(_MaintenanceSnapshot) _then;

/// Create a copy of MaintenanceSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookings = null,Object? inventoryReports = null,Object? inspections = null,Object? tasks = null,Object? charges = null,}) {
  return _then(_MaintenanceSnapshot(
bookings: null == bookings ? _self._bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<Booking>,inventoryReports: null == inventoryReports ? _self._inventoryReports : inventoryReports // ignore: cast_nullable_to_non_nullable
as List<InventoryReport>,inspections: null == inspections ? _self._inspections : inspections // ignore: cast_nullable_to_non_nullable
as List<Inspection>,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<MaintenanceTask>,charges: null == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<Charge>,
  ));
}


}

// dart format on
