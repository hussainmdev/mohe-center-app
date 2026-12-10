// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppRecord {

@JsonKey(name: 'id') String? get id;@JsonKey(name: 'title') String? get title;@JsonKey(name: 'client_name') String? get clientName;@JsonKey(name: 'client_id', includeFromJson: false) String? get clientId;@JsonKey(name: 'device_model') String? get deviceModel;@JsonKey(name: 'price') int get price;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'details') String? get details;
/// Create a copy of AppRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppRecordCopyWith<AppRecord> get copyWith => _$AppRecordCopyWithImpl<AppRecord>(this as AppRecord, _$identity);

  /// Serializes this AppRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.clientName, _this.clientName) || other.clientName == _this.clientName)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.deviceModel, _this.deviceModel) || other.deviceModel == _this.deviceModel)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.details, _this.details) || other.details == _this.details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppRecord;
  return Object.hash(runtimeType,_this.id,_this.title,_this.clientName,_this.clientId,_this.deviceModel,_this.price,_this.createdAt,_this.details);
}

@override
String toString() {
  final _this = this as AppRecord;
  return 'AppRecord(id: ${_this.id}, title: ${_this.title}, clientName: ${_this.clientName}, clientId: ${_this.clientId}, deviceModel: ${_this.deviceModel}, price: ${_this.price}, createdAt: ${_this.createdAt}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $AppRecordCopyWith<$Res>  {
  factory $AppRecordCopyWith(AppRecord value, $Res Function(AppRecord) _then) = _$AppRecordCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String? id,@JsonKey(name: 'title') String? title,@JsonKey(name: 'client_name') String? clientName,@JsonKey(name: 'client_id', includeFromJson: false) String? clientId,@JsonKey(name: 'device_model') String? deviceModel,@JsonKey(name: 'price') int price,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'details') String? details
});




}
/// @nodoc
class _$AppRecordCopyWithImpl<$Res>
    implements $AppRecordCopyWith<$Res> {
  _$AppRecordCopyWithImpl(this._self, this._then);

  final AppRecord _self;
  final $Res Function(AppRecord) _then;

/// Create a copy of AppRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? clientName = freezed,Object? clientId = freezed,Object? deviceModel = freezed,Object? price = null,Object? createdAt = null,Object? details = freezed,}) {
  return _then(AppRecord(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,deviceModel: freezed == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppRecord].
extension AppRecordPatterns on AppRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppRecord value)  $default,){
final _that = this;
switch (_that) {
case _AppRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppRecord value)?  $default,){
final _that = this;
switch (_that) {
case _AppRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String? id, @JsonKey(name: 'title')  String? title, @JsonKey(name: 'client_name')  String? clientName, @JsonKey(name: 'client_id', includeFromJson: false)  String? clientId, @JsonKey(name: 'device_model')  String? deviceModel, @JsonKey(name: 'price')  int price, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'details')  String? details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppRecord() when $default != null:
return $default(_that.id,_that.title,_that.clientName,_that.clientId,_that.deviceModel,_that.price,_that.createdAt,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String? id, @JsonKey(name: 'title')  String? title, @JsonKey(name: 'client_name')  String? clientName, @JsonKey(name: 'client_id', includeFromJson: false)  String? clientId, @JsonKey(name: 'device_model')  String? deviceModel, @JsonKey(name: 'price')  int price, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'details')  String? details)  $default,) {final _that = this;
switch (_that) {
case _AppRecord():
return $default(_that.id,_that.title,_that.clientName,_that.clientId,_that.deviceModel,_that.price,_that.createdAt,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String? id, @JsonKey(name: 'title')  String? title, @JsonKey(name: 'client_name')  String? clientName, @JsonKey(name: 'client_id', includeFromJson: false)  String? clientId, @JsonKey(name: 'device_model')  String? deviceModel, @JsonKey(name: 'price')  int price, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'details')  String? details)?  $default,) {final _that = this;
switch (_that) {
case _AppRecord() when $default != null:
return $default(_that.id,_that.title,_that.clientName,_that.clientId,_that.deviceModel,_that.price,_that.createdAt,_that.details);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppRecord extends AppRecord {
  const _AppRecord({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'title') required this.title, @JsonKey(name: 'client_name') required this.clientName, @JsonKey(name: 'client_id', includeFromJson: false) this.clientId, @JsonKey(name: 'device_model') required this.deviceModel, @JsonKey(name: 'price') required this.price, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'details') this.details}): super._();
  factory _AppRecord.fromJson(Map<String, dynamic> json) => _$AppRecordFromJson(json);

@override@JsonKey(name: 'id') final  String? id;
@override@JsonKey(name: 'title') final  String? title;
@override@JsonKey(name: 'client_name') final  String? clientName;
@override@JsonKey(name: 'client_id', includeFromJson: false) final  String? clientId;
@override@JsonKey(name: 'device_model') final  String? deviceModel;
@override@JsonKey(name: 'price') final  int price;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'details') final  String? details;

/// Create a copy of AppRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppRecordCopyWith<_AppRecord> get copyWith => __$AppRecordCopyWithImpl<_AppRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&(identical(other.price, price) || other.price == price)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.details, details) || other.details == details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,clientName,clientId,deviceModel,price,createdAt,details);
}

@override
String toString() {
    return 'AppRecord(id: $id, title: $title, clientName: $clientName, clientId: $clientId, deviceModel: $deviceModel, price: $price, createdAt: $createdAt, details: $details)';
}


}

/// @nodoc
abstract mixin class _$AppRecordCopyWith<$Res> implements $AppRecordCopyWith<$Res> {
  factory _$AppRecordCopyWith(_AppRecord value, $Res Function(_AppRecord) _then) = __$AppRecordCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String? id,@JsonKey(name: 'title') String? title,@JsonKey(name: 'client_name') String? clientName,@JsonKey(name: 'client_id', includeFromJson: false) String? clientId,@JsonKey(name: 'device_model') String? deviceModel,@JsonKey(name: 'price') int price,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'details') String? details
});




}
/// @nodoc
class __$AppRecordCopyWithImpl<$Res>
    implements _$AppRecordCopyWith<$Res> {
  __$AppRecordCopyWithImpl(this._self, this._then);

  final _AppRecord _self;
  final $Res Function(_AppRecord) _then;

/// Create a copy of AppRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? clientName = freezed,Object? clientId = freezed,Object? deviceModel = freezed,Object? price = null,Object? createdAt = null,Object? details = freezed,}) {
  return _then(_AppRecord(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,deviceModel: freezed == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
