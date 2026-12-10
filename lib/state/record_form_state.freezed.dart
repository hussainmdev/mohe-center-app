// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordFormState {

 bool get attemptedSubmit; String? get customerError; String? get serviceError; String? get modelError; String? get priceError;
/// Create a copy of RecordFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordFormStateCopyWith<RecordFormState> get copyWith => _$RecordFormStateCopyWithImpl<RecordFormState>(this as RecordFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordFormState&&(identical(other.attemptedSubmit, _this.attemptedSubmit) || other.attemptedSubmit == _this.attemptedSubmit)&&(identical(other.customerError, _this.customerError) || other.customerError == _this.customerError)&&(identical(other.serviceError, _this.serviceError) || other.serviceError == _this.serviceError)&&(identical(other.modelError, _this.modelError) || other.modelError == _this.modelError)&&(identical(other.priceError, _this.priceError) || other.priceError == _this.priceError));
}


@override
int get hashCode {
  final _this = this as RecordFormState;
  return Object.hash(runtimeType,_this.attemptedSubmit,_this.customerError,_this.serviceError,_this.modelError,_this.priceError);
}

@override
String toString() {
  final _this = this as RecordFormState;
  return 'RecordFormState(attemptedSubmit: ${_this.attemptedSubmit}, customerError: ${_this.customerError}, serviceError: ${_this.serviceError}, modelError: ${_this.modelError}, priceError: ${_this.priceError})';
}


}

/// @nodoc
abstract mixin class $RecordFormStateCopyWith<$Res>  {
  factory $RecordFormStateCopyWith(RecordFormState value, $Res Function(RecordFormState) _then) = _$RecordFormStateCopyWithImpl;
@useResult
$Res call({
 bool attemptedSubmit, String? customerError, String? serviceError, String? modelError, String? priceError
});




}
/// @nodoc
class _$RecordFormStateCopyWithImpl<$Res>
    implements $RecordFormStateCopyWith<$Res> {
  _$RecordFormStateCopyWithImpl(this._self, this._then);

  final RecordFormState _self;
  final $Res Function(RecordFormState) _then;

/// Create a copy of RecordFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptedSubmit = null,Object? customerError = freezed,Object? serviceError = freezed,Object? modelError = freezed,Object? priceError = freezed,}) {
  return _then(RecordFormState(
attemptedSubmit: null == attemptedSubmit ? _self.attemptedSubmit : attemptedSubmit // ignore: cast_nullable_to_non_nullable
as bool,customerError: freezed == customerError ? _self.customerError : customerError // ignore: cast_nullable_to_non_nullable
as String?,serviceError: freezed == serviceError ? _self.serviceError : serviceError // ignore: cast_nullable_to_non_nullable
as String?,modelError: freezed == modelError ? _self.modelError : modelError // ignore: cast_nullable_to_non_nullable
as String?,priceError: freezed == priceError ? _self.priceError : priceError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordFormState].
extension RecordFormStatePatterns on RecordFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordFormState value)  $default,){
final _that = this;
switch (_that) {
case _RecordFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordFormState value)?  $default,){
final _that = this;
switch (_that) {
case _RecordFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool attemptedSubmit,  String? customerError,  String? serviceError,  String? modelError,  String? priceError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordFormState() when $default != null:
return $default(_that.attemptedSubmit,_that.customerError,_that.serviceError,_that.modelError,_that.priceError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool attemptedSubmit,  String? customerError,  String? serviceError,  String? modelError,  String? priceError)  $default,) {final _that = this;
switch (_that) {
case _RecordFormState():
return $default(_that.attemptedSubmit,_that.customerError,_that.serviceError,_that.modelError,_that.priceError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool attemptedSubmit,  String? customerError,  String? serviceError,  String? modelError,  String? priceError)?  $default,) {final _that = this;
switch (_that) {
case _RecordFormState() when $default != null:
return $default(_that.attemptedSubmit,_that.customerError,_that.serviceError,_that.modelError,_that.priceError);case _:
  return null;

}
}

}

/// @nodoc


class _RecordFormState extends RecordFormState {
  const _RecordFormState({this.attemptedSubmit = false, this.customerError = null, this.serviceError = null, this.modelError = null, this.priceError = null}): super._();
  

@override@JsonKey() final  bool attemptedSubmit;
@override@JsonKey() final  String? customerError;
@override@JsonKey() final  String? serviceError;
@override@JsonKey() final  String? modelError;
@override@JsonKey() final  String? priceError;

/// Create a copy of RecordFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordFormStateCopyWith<_RecordFormState> get copyWith => __$RecordFormStateCopyWithImpl<_RecordFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordFormState&&(identical(other.attemptedSubmit, attemptedSubmit) || other.attemptedSubmit == attemptedSubmit)&&(identical(other.customerError, customerError) || other.customerError == customerError)&&(identical(other.serviceError, serviceError) || other.serviceError == serviceError)&&(identical(other.modelError, modelError) || other.modelError == modelError)&&(identical(other.priceError, priceError) || other.priceError == priceError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,attemptedSubmit,customerError,serviceError,modelError,priceError);
}

@override
String toString() {
    return 'RecordFormState(attemptedSubmit: $attemptedSubmit, customerError: $customerError, serviceError: $serviceError, modelError: $modelError, priceError: $priceError)';
}


}

/// @nodoc
abstract mixin class _$RecordFormStateCopyWith<$Res> implements $RecordFormStateCopyWith<$Res> {
  factory _$RecordFormStateCopyWith(_RecordFormState value, $Res Function(_RecordFormState) _then) = __$RecordFormStateCopyWithImpl;
@override @useResult
$Res call({
 bool attemptedSubmit, String? customerError, String? serviceError, String? modelError, String? priceError
});




}
/// @nodoc
class __$RecordFormStateCopyWithImpl<$Res>
    implements _$RecordFormStateCopyWith<$Res> {
  __$RecordFormStateCopyWithImpl(this._self, this._then);

  final _RecordFormState _self;
  final $Res Function(_RecordFormState) _then;

/// Create a copy of RecordFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptedSubmit = null,Object? customerError = freezed,Object? serviceError = freezed,Object? modelError = freezed,Object? priceError = freezed,}) {
  return _then(_RecordFormState(
attemptedSubmit: null == attemptedSubmit ? _self.attemptedSubmit : attemptedSubmit // ignore: cast_nullable_to_non_nullable
as bool,customerError: freezed == customerError ? _self.customerError : customerError // ignore: cast_nullable_to_non_nullable
as String?,serviceError: freezed == serviceError ? _self.serviceError : serviceError // ignore: cast_nullable_to_non_nullable
as String?,modelError: freezed == modelError ? _self.modelError : modelError // ignore: cast_nullable_to_non_nullable
as String?,priceError: freezed == priceError ? _self.priceError : priceError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
