// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inspection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InspectionNote {

 DateTime get notedOn; String get text;
/// Create a copy of InspectionNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InspectionNoteCopyWith<InspectionNote> get copyWith => _$InspectionNoteCopyWithImpl<InspectionNote>(this as InspectionNote, _$identity);

  /// Serializes this InspectionNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InspectionNote&&(identical(other.notedOn, notedOn) || other.notedOn == notedOn)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,notedOn,text);

@override
String toString() {
  return 'InspectionNote(notedOn: $notedOn, text: $text)';
}


}

/// @nodoc
abstract mixin class $InspectionNoteCopyWith<$Res>  {
  factory $InspectionNoteCopyWith(InspectionNote value, $Res Function(InspectionNote) _then) = _$InspectionNoteCopyWithImpl;
@useResult
$Res call({
 DateTime notedOn, String text
});




}
/// @nodoc
class _$InspectionNoteCopyWithImpl<$Res>
    implements $InspectionNoteCopyWith<$Res> {
  _$InspectionNoteCopyWithImpl(this._self, this._then);

  final InspectionNote _self;
  final $Res Function(InspectionNote) _then;

/// Create a copy of InspectionNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notedOn = null,Object? text = null,}) {
  return _then(_self.copyWith(
notedOn: null == notedOn ? _self.notedOn : notedOn // ignore: cast_nullable_to_non_nullable
as DateTime,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InspectionNote].
extension InspectionNotePatterns on InspectionNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InspectionNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InspectionNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InspectionNote value)  $default,){
final _that = this;
switch (_that) {
case _InspectionNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InspectionNote value)?  $default,){
final _that = this;
switch (_that) {
case _InspectionNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime notedOn,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InspectionNote() when $default != null:
return $default(_that.notedOn,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime notedOn,  String text)  $default,) {final _that = this;
switch (_that) {
case _InspectionNote():
return $default(_that.notedOn,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime notedOn,  String text)?  $default,) {final _that = this;
switch (_that) {
case _InspectionNote() when $default != null:
return $default(_that.notedOn,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InspectionNote implements InspectionNote {
  const _InspectionNote({required this.notedOn, required this.text});
  factory _InspectionNote.fromJson(Map<String, dynamic> json) => _$InspectionNoteFromJson(json);

@override final  DateTime notedOn;
@override final  String text;

/// Create a copy of InspectionNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectionNoteCopyWith<_InspectionNote> get copyWith => __$InspectionNoteCopyWithImpl<_InspectionNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InspectionNoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InspectionNote&&(identical(other.notedOn, notedOn) || other.notedOn == notedOn)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,notedOn,text);

@override
String toString() {
  return 'InspectionNote(notedOn: $notedOn, text: $text)';
}


}

/// @nodoc
abstract mixin class _$InspectionNoteCopyWith<$Res> implements $InspectionNoteCopyWith<$Res> {
  factory _$InspectionNoteCopyWith(_InspectionNote value, $Res Function(_InspectionNote) _then) = __$InspectionNoteCopyWithImpl;
@override @useResult
$Res call({
 DateTime notedOn, String text
});




}
/// @nodoc
class __$InspectionNoteCopyWithImpl<$Res>
    implements _$InspectionNoteCopyWith<$Res> {
  __$InspectionNoteCopyWithImpl(this._self, this._then);

  final _InspectionNote _self;
  final $Res Function(_InspectionNote) _then;

/// Create a copy of InspectionNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notedOn = null,Object? text = null,}) {
  return _then(_InspectionNote(
notedOn: null == notedOn ? _self.notedOn : notedOn // ignore: cast_nullable_to_non_nullable
as DateTime,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$InspectionItemAction {

 String get id; String get item; String get notes; String get location; String? get evidenceAssetPath; String? get chargeId;
/// Create a copy of InspectionItemAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InspectionItemActionCopyWith<InspectionItemAction> get copyWith => _$InspectionItemActionCopyWithImpl<InspectionItemAction>(this as InspectionItemAction, _$identity);

  /// Serializes this InspectionItemAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InspectionItemAction&&(identical(other.id, id) || other.id == id)&&(identical(other.item, item) || other.item == item)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.location, location) || other.location == location)&&(identical(other.evidenceAssetPath, evidenceAssetPath) || other.evidenceAssetPath == evidenceAssetPath)&&(identical(other.chargeId, chargeId) || other.chargeId == chargeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,item,notes,location,evidenceAssetPath,chargeId);

@override
String toString() {
  return 'InspectionItemAction(id: $id, item: $item, notes: $notes, location: $location, evidenceAssetPath: $evidenceAssetPath, chargeId: $chargeId)';
}


}

/// @nodoc
abstract mixin class $InspectionItemActionCopyWith<$Res>  {
  factory $InspectionItemActionCopyWith(InspectionItemAction value, $Res Function(InspectionItemAction) _then) = _$InspectionItemActionCopyWithImpl;
@useResult
$Res call({
 String id, String item, String notes, String location, String? evidenceAssetPath, String? chargeId
});




}
/// @nodoc
class _$InspectionItemActionCopyWithImpl<$Res>
    implements $InspectionItemActionCopyWith<$Res> {
  _$InspectionItemActionCopyWithImpl(this._self, this._then);

  final InspectionItemAction _self;
  final $Res Function(InspectionItemAction) _then;

/// Create a copy of InspectionItemAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? item = null,Object? notes = null,Object? location = null,Object? evidenceAssetPath = freezed,Object? chargeId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,evidenceAssetPath: freezed == evidenceAssetPath ? _self.evidenceAssetPath : evidenceAssetPath // ignore: cast_nullable_to_non_nullable
as String?,chargeId: freezed == chargeId ? _self.chargeId : chargeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InspectionItemAction].
extension InspectionItemActionPatterns on InspectionItemAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InspectionItemAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InspectionItemAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InspectionItemAction value)  $default,){
final _that = this;
switch (_that) {
case _InspectionItemAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InspectionItemAction value)?  $default,){
final _that = this;
switch (_that) {
case _InspectionItemAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String item,  String notes,  String location,  String? evidenceAssetPath,  String? chargeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InspectionItemAction() when $default != null:
return $default(_that.id,_that.item,_that.notes,_that.location,_that.evidenceAssetPath,_that.chargeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String item,  String notes,  String location,  String? evidenceAssetPath,  String? chargeId)  $default,) {final _that = this;
switch (_that) {
case _InspectionItemAction():
return $default(_that.id,_that.item,_that.notes,_that.location,_that.evidenceAssetPath,_that.chargeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String item,  String notes,  String location,  String? evidenceAssetPath,  String? chargeId)?  $default,) {final _that = this;
switch (_that) {
case _InspectionItemAction() when $default != null:
return $default(_that.id,_that.item,_that.notes,_that.location,_that.evidenceAssetPath,_that.chargeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InspectionItemAction implements InspectionItemAction {
  const _InspectionItemAction({required this.id, required this.item, required this.notes, required this.location, this.evidenceAssetPath, this.chargeId});
  factory _InspectionItemAction.fromJson(Map<String, dynamic> json) => _$InspectionItemActionFromJson(json);

@override final  String id;
@override final  String item;
@override final  String notes;
@override final  String location;
@override final  String? evidenceAssetPath;
@override final  String? chargeId;

/// Create a copy of InspectionItemAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectionItemActionCopyWith<_InspectionItemAction> get copyWith => __$InspectionItemActionCopyWithImpl<_InspectionItemAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InspectionItemActionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InspectionItemAction&&(identical(other.id, id) || other.id == id)&&(identical(other.item, item) || other.item == item)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.location, location) || other.location == location)&&(identical(other.evidenceAssetPath, evidenceAssetPath) || other.evidenceAssetPath == evidenceAssetPath)&&(identical(other.chargeId, chargeId) || other.chargeId == chargeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,item,notes,location,evidenceAssetPath,chargeId);

@override
String toString() {
  return 'InspectionItemAction(id: $id, item: $item, notes: $notes, location: $location, evidenceAssetPath: $evidenceAssetPath, chargeId: $chargeId)';
}


}

/// @nodoc
abstract mixin class _$InspectionItemActionCopyWith<$Res> implements $InspectionItemActionCopyWith<$Res> {
  factory _$InspectionItemActionCopyWith(_InspectionItemAction value, $Res Function(_InspectionItemAction) _then) = __$InspectionItemActionCopyWithImpl;
@override @useResult
$Res call({
 String id, String item, String notes, String location, String? evidenceAssetPath, String? chargeId
});




}
/// @nodoc
class __$InspectionItemActionCopyWithImpl<$Res>
    implements _$InspectionItemActionCopyWith<$Res> {
  __$InspectionItemActionCopyWithImpl(this._self, this._then);

  final _InspectionItemAction _self;
  final $Res Function(_InspectionItemAction) _then;

/// Create a copy of InspectionItemAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? item = null,Object? notes = null,Object? location = null,Object? evidenceAssetPath = freezed,Object? chargeId = freezed,}) {
  return _then(_InspectionItemAction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,evidenceAssetPath: freezed == evidenceAssetPath ? _self.evidenceAssetPath : evidenceAssetPath // ignore: cast_nullable_to_non_nullable
as String?,chargeId: freezed == chargeId ? _self.chargeId : chargeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$InspectionItemUpdate {

 String get id; String get item; String get conditionNote;
/// Create a copy of InspectionItemUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InspectionItemUpdateCopyWith<InspectionItemUpdate> get copyWith => _$InspectionItemUpdateCopyWithImpl<InspectionItemUpdate>(this as InspectionItemUpdate, _$identity);

  /// Serializes this InspectionItemUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InspectionItemUpdate&&(identical(other.id, id) || other.id == id)&&(identical(other.item, item) || other.item == item)&&(identical(other.conditionNote, conditionNote) || other.conditionNote == conditionNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,item,conditionNote);

@override
String toString() {
  return 'InspectionItemUpdate(id: $id, item: $item, conditionNote: $conditionNote)';
}


}

/// @nodoc
abstract mixin class $InspectionItemUpdateCopyWith<$Res>  {
  factory $InspectionItemUpdateCopyWith(InspectionItemUpdate value, $Res Function(InspectionItemUpdate) _then) = _$InspectionItemUpdateCopyWithImpl;
@useResult
$Res call({
 String id, String item, String conditionNote
});




}
/// @nodoc
class _$InspectionItemUpdateCopyWithImpl<$Res>
    implements $InspectionItemUpdateCopyWith<$Res> {
  _$InspectionItemUpdateCopyWithImpl(this._self, this._then);

  final InspectionItemUpdate _self;
  final $Res Function(InspectionItemUpdate) _then;

/// Create a copy of InspectionItemUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? item = null,Object? conditionNote = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,conditionNote: null == conditionNote ? _self.conditionNote : conditionNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InspectionItemUpdate].
extension InspectionItemUpdatePatterns on InspectionItemUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InspectionItemUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InspectionItemUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InspectionItemUpdate value)  $default,){
final _that = this;
switch (_that) {
case _InspectionItemUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InspectionItemUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _InspectionItemUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String item,  String conditionNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InspectionItemUpdate() when $default != null:
return $default(_that.id,_that.item,_that.conditionNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String item,  String conditionNote)  $default,) {final _that = this;
switch (_that) {
case _InspectionItemUpdate():
return $default(_that.id,_that.item,_that.conditionNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String item,  String conditionNote)?  $default,) {final _that = this;
switch (_that) {
case _InspectionItemUpdate() when $default != null:
return $default(_that.id,_that.item,_that.conditionNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InspectionItemUpdate implements InspectionItemUpdate {
  const _InspectionItemUpdate({required this.id, required this.item, required this.conditionNote});
  factory _InspectionItemUpdate.fromJson(Map<String, dynamic> json) => _$InspectionItemUpdateFromJson(json);

@override final  String id;
@override final  String item;
@override final  String conditionNote;

/// Create a copy of InspectionItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectionItemUpdateCopyWith<_InspectionItemUpdate> get copyWith => __$InspectionItemUpdateCopyWithImpl<_InspectionItemUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InspectionItemUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InspectionItemUpdate&&(identical(other.id, id) || other.id == id)&&(identical(other.item, item) || other.item == item)&&(identical(other.conditionNote, conditionNote) || other.conditionNote == conditionNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,item,conditionNote);

@override
String toString() {
  return 'InspectionItemUpdate(id: $id, item: $item, conditionNote: $conditionNote)';
}


}

/// @nodoc
abstract mixin class _$InspectionItemUpdateCopyWith<$Res> implements $InspectionItemUpdateCopyWith<$Res> {
  factory _$InspectionItemUpdateCopyWith(_InspectionItemUpdate value, $Res Function(_InspectionItemUpdate) _then) = __$InspectionItemUpdateCopyWithImpl;
@override @useResult
$Res call({
 String id, String item, String conditionNote
});




}
/// @nodoc
class __$InspectionItemUpdateCopyWithImpl<$Res>
    implements _$InspectionItemUpdateCopyWith<$Res> {
  __$InspectionItemUpdateCopyWithImpl(this._self, this._then);

  final _InspectionItemUpdate _self;
  final $Res Function(_InspectionItemUpdate) _then;

/// Create a copy of InspectionItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? item = null,Object? conditionNote = null,}) {
  return _then(_InspectionItemUpdate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,conditionNote: null == conditionNote ? _self.conditionNote : conditionNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Inspection {

 String get id; String get bookingId; InspectionType get type; DateTime get inspectedOn; List<InspectionNote> get generalNotes; List<InspectionItemAction> get itemActions; List<InspectionItemUpdate> get itemUpdates;
/// Create a copy of Inspection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InspectionCopyWith<Inspection> get copyWith => _$InspectionCopyWithImpl<Inspection>(this as Inspection, _$identity);

  /// Serializes this Inspection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Inspection&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.type, type) || other.type == type)&&(identical(other.inspectedOn, inspectedOn) || other.inspectedOn == inspectedOn)&&const DeepCollectionEquality().equals(other.generalNotes, generalNotes)&&const DeepCollectionEquality().equals(other.itemActions, itemActions)&&const DeepCollectionEquality().equals(other.itemUpdates, itemUpdates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,type,inspectedOn,const DeepCollectionEquality().hash(generalNotes),const DeepCollectionEquality().hash(itemActions),const DeepCollectionEquality().hash(itemUpdates));

@override
String toString() {
  return 'Inspection(id: $id, bookingId: $bookingId, type: $type, inspectedOn: $inspectedOn, generalNotes: $generalNotes, itemActions: $itemActions, itemUpdates: $itemUpdates)';
}


}

/// @nodoc
abstract mixin class $InspectionCopyWith<$Res>  {
  factory $InspectionCopyWith(Inspection value, $Res Function(Inspection) _then) = _$InspectionCopyWithImpl;
@useResult
$Res call({
 String id, String bookingId, InspectionType type, DateTime inspectedOn, List<InspectionNote> generalNotes, List<InspectionItemAction> itemActions, List<InspectionItemUpdate> itemUpdates
});




}
/// @nodoc
class _$InspectionCopyWithImpl<$Res>
    implements $InspectionCopyWith<$Res> {
  _$InspectionCopyWithImpl(this._self, this._then);

  final Inspection _self;
  final $Res Function(Inspection) _then;

/// Create a copy of Inspection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? type = null,Object? inspectedOn = null,Object? generalNotes = null,Object? itemActions = null,Object? itemUpdates = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as InspectionType,inspectedOn: null == inspectedOn ? _self.inspectedOn : inspectedOn // ignore: cast_nullable_to_non_nullable
as DateTime,generalNotes: null == generalNotes ? _self.generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as List<InspectionNote>,itemActions: null == itemActions ? _self.itemActions : itemActions // ignore: cast_nullable_to_non_nullable
as List<InspectionItemAction>,itemUpdates: null == itemUpdates ? _self.itemUpdates : itemUpdates // ignore: cast_nullable_to_non_nullable
as List<InspectionItemUpdate>,
  ));
}

}


/// Adds pattern-matching-related methods to [Inspection].
extension InspectionPatterns on Inspection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Inspection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Inspection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Inspection value)  $default,){
final _that = this;
switch (_that) {
case _Inspection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Inspection value)?  $default,){
final _that = this;
switch (_that) {
case _Inspection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String bookingId,  InspectionType type,  DateTime inspectedOn,  List<InspectionNote> generalNotes,  List<InspectionItemAction> itemActions,  List<InspectionItemUpdate> itemUpdates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Inspection() when $default != null:
return $default(_that.id,_that.bookingId,_that.type,_that.inspectedOn,_that.generalNotes,_that.itemActions,_that.itemUpdates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String bookingId,  InspectionType type,  DateTime inspectedOn,  List<InspectionNote> generalNotes,  List<InspectionItemAction> itemActions,  List<InspectionItemUpdate> itemUpdates)  $default,) {final _that = this;
switch (_that) {
case _Inspection():
return $default(_that.id,_that.bookingId,_that.type,_that.inspectedOn,_that.generalNotes,_that.itemActions,_that.itemUpdates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String bookingId,  InspectionType type,  DateTime inspectedOn,  List<InspectionNote> generalNotes,  List<InspectionItemAction> itemActions,  List<InspectionItemUpdate> itemUpdates)?  $default,) {final _that = this;
switch (_that) {
case _Inspection() when $default != null:
return $default(_that.id,_that.bookingId,_that.type,_that.inspectedOn,_that.generalNotes,_that.itemActions,_that.itemUpdates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Inspection implements Inspection {
  const _Inspection({required this.id, required this.bookingId, required this.type, required this.inspectedOn, final  List<InspectionNote> generalNotes = const <InspectionNote>[], final  List<InspectionItemAction> itemActions = const <InspectionItemAction>[], final  List<InspectionItemUpdate> itemUpdates = const <InspectionItemUpdate>[]}): _generalNotes = generalNotes,_itemActions = itemActions,_itemUpdates = itemUpdates;
  factory _Inspection.fromJson(Map<String, dynamic> json) => _$InspectionFromJson(json);

@override final  String id;
@override final  String bookingId;
@override final  InspectionType type;
@override final  DateTime inspectedOn;
 final  List<InspectionNote> _generalNotes;
@override@JsonKey() List<InspectionNote> get generalNotes {
  if (_generalNotes is EqualUnmodifiableListView) return _generalNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_generalNotes);
}

 final  List<InspectionItemAction> _itemActions;
@override@JsonKey() List<InspectionItemAction> get itemActions {
  if (_itemActions is EqualUnmodifiableListView) return _itemActions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemActions);
}

 final  List<InspectionItemUpdate> _itemUpdates;
@override@JsonKey() List<InspectionItemUpdate> get itemUpdates {
  if (_itemUpdates is EqualUnmodifiableListView) return _itemUpdates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemUpdates);
}


/// Create a copy of Inspection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectionCopyWith<_Inspection> get copyWith => __$InspectionCopyWithImpl<_Inspection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InspectionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Inspection&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.type, type) || other.type == type)&&(identical(other.inspectedOn, inspectedOn) || other.inspectedOn == inspectedOn)&&const DeepCollectionEquality().equals(other._generalNotes, _generalNotes)&&const DeepCollectionEquality().equals(other._itemActions, _itemActions)&&const DeepCollectionEquality().equals(other._itemUpdates, _itemUpdates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,type,inspectedOn,const DeepCollectionEquality().hash(_generalNotes),const DeepCollectionEquality().hash(_itemActions),const DeepCollectionEquality().hash(_itemUpdates));

@override
String toString() {
  return 'Inspection(id: $id, bookingId: $bookingId, type: $type, inspectedOn: $inspectedOn, generalNotes: $generalNotes, itemActions: $itemActions, itemUpdates: $itemUpdates)';
}


}

/// @nodoc
abstract mixin class _$InspectionCopyWith<$Res> implements $InspectionCopyWith<$Res> {
  factory _$InspectionCopyWith(_Inspection value, $Res Function(_Inspection) _then) = __$InspectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String bookingId, InspectionType type, DateTime inspectedOn, List<InspectionNote> generalNotes, List<InspectionItemAction> itemActions, List<InspectionItemUpdate> itemUpdates
});




}
/// @nodoc
class __$InspectionCopyWithImpl<$Res>
    implements _$InspectionCopyWith<$Res> {
  __$InspectionCopyWithImpl(this._self, this._then);

  final _Inspection _self;
  final $Res Function(_Inspection) _then;

/// Create a copy of Inspection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? type = null,Object? inspectedOn = null,Object? generalNotes = null,Object? itemActions = null,Object? itemUpdates = null,}) {
  return _then(_Inspection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as InspectionType,inspectedOn: null == inspectedOn ? _self.inspectedOn : inspectedOn // ignore: cast_nullable_to_non_nullable
as DateTime,generalNotes: null == generalNotes ? _self._generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as List<InspectionNote>,itemActions: null == itemActions ? _self._itemActions : itemActions // ignore: cast_nullable_to_non_nullable
as List<InspectionItemAction>,itemUpdates: null == itemUpdates ? _self._itemUpdates : itemUpdates // ignore: cast_nullable_to_non_nullable
as List<InspectionItemUpdate>,
  ));
}


}

// dart format on
