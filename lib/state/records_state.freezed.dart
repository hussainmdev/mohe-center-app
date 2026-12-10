// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'records_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordsState {

 List<AppRecord> get allRecords; List<AppRecord> get searchedRecords; String? get errorMessage; bool get hasMoreAll; bool get hasMoreSearched; bool get isLoading; int get pageNumber; String get searchQuery;
/// Create a copy of RecordsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordsStateCopyWith<RecordsState> get copyWith => _$RecordsStateCopyWithImpl<RecordsState>(this as RecordsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordsState&&const DeepCollectionEquality().equals(other.allRecords, _this.allRecords)&&const DeepCollectionEquality().equals(other.searchedRecords, _this.searchedRecords)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.hasMoreAll, _this.hasMoreAll) || other.hasMoreAll == _this.hasMoreAll)&&(identical(other.hasMoreSearched, _this.hasMoreSearched) || other.hasMoreSearched == _this.hasMoreSearched)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.pageNumber, _this.pageNumber) || other.pageNumber == _this.pageNumber)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery));
}


@override
int get hashCode {
  final _this = this as RecordsState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.allRecords),const DeepCollectionEquality().hash(_this.searchedRecords),_this.errorMessage,_this.hasMoreAll,_this.hasMoreSearched,_this.isLoading,_this.pageNumber,_this.searchQuery);
}

@override
String toString() {
  final _this = this as RecordsState;
  return 'RecordsState(allRecords: ${_this.allRecords}, searchedRecords: ${_this.searchedRecords}, errorMessage: ${_this.errorMessage}, hasMoreAll: ${_this.hasMoreAll}, hasMoreSearched: ${_this.hasMoreSearched}, isLoading: ${_this.isLoading}, pageNumber: ${_this.pageNumber}, searchQuery: ${_this.searchQuery})';
}


}

/// @nodoc
abstract mixin class $RecordsStateCopyWith<$Res>  {
  factory $RecordsStateCopyWith(RecordsState value, $Res Function(RecordsState) _then) = _$RecordsStateCopyWithImpl;
@useResult
$Res call({
 List<AppRecord> allRecords, List<AppRecord> searchedRecords, String? errorMessage, bool hasMoreAll, bool hasMoreSearched, bool isLoading, int pageNumber, String searchQuery
});




}
/// @nodoc
class _$RecordsStateCopyWithImpl<$Res>
    implements $RecordsStateCopyWith<$Res> {
  _$RecordsStateCopyWithImpl(this._self, this._then);

  final RecordsState _self;
  final $Res Function(RecordsState) _then;

/// Create a copy of RecordsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allRecords = null,Object? searchedRecords = null,Object? errorMessage = freezed,Object? hasMoreAll = null,Object? hasMoreSearched = null,Object? isLoading = null,Object? pageNumber = null,Object? searchQuery = null,}) {
  return _then(RecordsState(
allRecords: null == allRecords ? _self.allRecords : allRecords // ignore: cast_nullable_to_non_nullable
as List<AppRecord>,searchedRecords: null == searchedRecords ? _self.searchedRecords : searchedRecords // ignore: cast_nullable_to_non_nullable
as List<AppRecord>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,hasMoreAll: null == hasMoreAll ? _self.hasMoreAll : hasMoreAll // ignore: cast_nullable_to_non_nullable
as bool,hasMoreSearched: null == hasMoreSearched ? _self.hasMoreSearched : hasMoreSearched // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,pageNumber: null == pageNumber ? _self.pageNumber : pageNumber // ignore: cast_nullable_to_non_nullable
as int,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordsState].
extension RecordsStatePatterns on RecordsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordsState value)  $default,){
final _that = this;
switch (_that) {
case _RecordsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordsState value)?  $default,){
final _that = this;
switch (_that) {
case _RecordsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AppRecord> allRecords,  List<AppRecord> searchedRecords,  String? errorMessage,  bool hasMoreAll,  bool hasMoreSearched,  bool isLoading,  int pageNumber,  String searchQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordsState() when $default != null:
return $default(_that.allRecords,_that.searchedRecords,_that.errorMessage,_that.hasMoreAll,_that.hasMoreSearched,_that.isLoading,_that.pageNumber,_that.searchQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AppRecord> allRecords,  List<AppRecord> searchedRecords,  String? errorMessage,  bool hasMoreAll,  bool hasMoreSearched,  bool isLoading,  int pageNumber,  String searchQuery)  $default,) {final _that = this;
switch (_that) {
case _RecordsState():
return $default(_that.allRecords,_that.searchedRecords,_that.errorMessage,_that.hasMoreAll,_that.hasMoreSearched,_that.isLoading,_that.pageNumber,_that.searchQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AppRecord> allRecords,  List<AppRecord> searchedRecords,  String? errorMessage,  bool hasMoreAll,  bool hasMoreSearched,  bool isLoading,  int pageNumber,  String searchQuery)?  $default,) {final _that = this;
switch (_that) {
case _RecordsState() when $default != null:
return $default(_that.allRecords,_that.searchedRecords,_that.errorMessage,_that.hasMoreAll,_that.hasMoreSearched,_that.isLoading,_that.pageNumber,_that.searchQuery);case _:
  return null;

}
}

}

/// @nodoc


class _RecordsState extends RecordsState {
  const _RecordsState({ List<AppRecord> allRecords = const [],  List<AppRecord> searchedRecords = const [], this.errorMessage = null, this.hasMoreAll = true, this.hasMoreSearched = true, this.isLoading = false, this.pageNumber = 1, this.searchQuery = ''}): _allRecords = allRecords,_searchedRecords = searchedRecords,super._();
  

 final  List<AppRecord> _allRecords;
@override@JsonKey() List<AppRecord> get allRecords {
  if (_allRecords is EqualUnmodifiableListView) return _allRecords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allRecords);
}

 final  List<AppRecord> _searchedRecords;
@override@JsonKey() List<AppRecord> get searchedRecords {
  if (_searchedRecords is EqualUnmodifiableListView) return _searchedRecords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchedRecords);
}

@override@JsonKey() final  String? errorMessage;
@override@JsonKey() final  bool hasMoreAll;
@override@JsonKey() final  bool hasMoreSearched;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  int pageNumber;
@override@JsonKey() final  String searchQuery;

/// Create a copy of RecordsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordsStateCopyWith<_RecordsState> get copyWith => __$RecordsStateCopyWithImpl<_RecordsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordsState&&const DeepCollectionEquality().equals(other.allRecords, _allRecords)&&const DeepCollectionEquality().equals(other.searchedRecords, _searchedRecords)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.hasMoreAll, hasMoreAll) || other.hasMoreAll == hasMoreAll)&&(identical(other.hasMoreSearched, hasMoreSearched) || other.hasMoreSearched == hasMoreSearched)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.pageNumber, pageNumber) || other.pageNumber == pageNumber)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_allRecords),const DeepCollectionEquality().hash(_searchedRecords),errorMessage,hasMoreAll,hasMoreSearched,isLoading,pageNumber,searchQuery);
}

@override
String toString() {
    return 'RecordsState(allRecords: $allRecords, searchedRecords: $searchedRecords, errorMessage: $errorMessage, hasMoreAll: $hasMoreAll, hasMoreSearched: $hasMoreSearched, isLoading: $isLoading, pageNumber: $pageNumber, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class _$RecordsStateCopyWith<$Res> implements $RecordsStateCopyWith<$Res> {
  factory _$RecordsStateCopyWith(_RecordsState value, $Res Function(_RecordsState) _then) = __$RecordsStateCopyWithImpl;
@override @useResult
$Res call({
 List<AppRecord> allRecords, List<AppRecord> searchedRecords, String? errorMessage, bool hasMoreAll, bool hasMoreSearched, bool isLoading, int pageNumber, String searchQuery
});




}
/// @nodoc
class __$RecordsStateCopyWithImpl<$Res>
    implements _$RecordsStateCopyWith<$Res> {
  __$RecordsStateCopyWithImpl(this._self, this._then);

  final _RecordsState _self;
  final $Res Function(_RecordsState) _then;

/// Create a copy of RecordsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allRecords = null,Object? searchedRecords = null,Object? errorMessage = freezed,Object? hasMoreAll = null,Object? hasMoreSearched = null,Object? isLoading = null,Object? pageNumber = null,Object? searchQuery = null,}) {
  return _then(_RecordsState(
allRecords: null == allRecords ? _self._allRecords : allRecords // ignore: cast_nullable_to_non_nullable
as List<AppRecord>,searchedRecords: null == searchedRecords ? _self._searchedRecords : searchedRecords // ignore: cast_nullable_to_non_nullable
as List<AppRecord>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,hasMoreAll: null == hasMoreAll ? _self.hasMoreAll : hasMoreAll // ignore: cast_nullable_to_non_nullable
as bool,hasMoreSearched: null == hasMoreSearched ? _self.hasMoreSearched : hasMoreSearched // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,pageNumber: null == pageNumber ? _self.pageNumber : pageNumber // ignore: cast_nullable_to_non_nullable
as int,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
