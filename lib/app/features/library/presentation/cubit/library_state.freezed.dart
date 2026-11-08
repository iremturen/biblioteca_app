// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryState {

 LibraryLoadStatus get status; List<LibraryBook> get books; LibraryFilter get filter; String get searchQuery; bool get searchHasFocus; bool get searchHasText; bool get isMutating; String? get errorMessage; String get progressCurrentPageInput; String get progressTotalPagesInput; String? get progressInputError;
/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryStateCopyWith<LibraryState> get copyWith => _$LibraryStateCopyWithImpl<LibraryState>(this as LibraryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.books, books)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.progressCurrentPageInput, progressCurrentPageInput) || other.progressCurrentPageInput == progressCurrentPageInput)&&(identical(other.progressTotalPagesInput, progressTotalPagesInput) || other.progressTotalPagesInput == progressTotalPagesInput)&&(identical(other.progressInputError, progressInputError) || other.progressInputError == progressInputError));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(books),filter,searchQuery,searchHasFocus,searchHasText,isMutating,errorMessage,progressCurrentPageInput,progressTotalPagesInput,progressInputError);

@override
String toString() {
  return 'LibraryState(status: $status, books: $books, filter: $filter, searchQuery: $searchQuery, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, isMutating: $isMutating, errorMessage: $errorMessage, progressCurrentPageInput: $progressCurrentPageInput, progressTotalPagesInput: $progressTotalPagesInput, progressInputError: $progressInputError)';
}


}

/// @nodoc
abstract mixin class $LibraryStateCopyWith<$Res>  {
  factory $LibraryStateCopyWith(LibraryState value, $Res Function(LibraryState) _then) = _$LibraryStateCopyWithImpl;
@useResult
$Res call({
 LibraryLoadStatus status, List<LibraryBook> books, LibraryFilter filter, String searchQuery, bool searchHasFocus, bool searchHasText, bool isMutating, String? errorMessage, String progressCurrentPageInput, String progressTotalPagesInput, String? progressInputError
});




}
/// @nodoc
class _$LibraryStateCopyWithImpl<$Res>
    implements $LibraryStateCopyWith<$Res> {
  _$LibraryStateCopyWithImpl(this._self, this._then);

  final LibraryState _self;
  final $Res Function(LibraryState) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? books = null,Object? filter = null,Object? searchQuery = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? isMutating = null,Object? errorMessage = freezed,Object? progressCurrentPageInput = null,Object? progressTotalPagesInput = null,Object? progressInputError = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LibraryLoadStatus,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<LibraryBook>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as LibraryFilter,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,progressCurrentPageInput: null == progressCurrentPageInput ? _self.progressCurrentPageInput : progressCurrentPageInput // ignore: cast_nullable_to_non_nullable
as String,progressTotalPagesInput: null == progressTotalPagesInput ? _self.progressTotalPagesInput : progressTotalPagesInput // ignore: cast_nullable_to_non_nullable
as String,progressInputError: freezed == progressInputError ? _self.progressInputError : progressInputError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryState].
extension LibraryStatePatterns on LibraryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryState value)  $default,){
final _that = this;
switch (_that) {
case _LibraryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryState value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LibraryLoadStatus status,  List<LibraryBook> books,  LibraryFilter filter,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  bool isMutating,  String? errorMessage,  String progressCurrentPageInput,  String progressTotalPagesInput,  String? progressInputError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryState() when $default != null:
return $default(_that.status,_that.books,_that.filter,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.isMutating,_that.errorMessage,_that.progressCurrentPageInput,_that.progressTotalPagesInput,_that.progressInputError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LibraryLoadStatus status,  List<LibraryBook> books,  LibraryFilter filter,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  bool isMutating,  String? errorMessage,  String progressCurrentPageInput,  String progressTotalPagesInput,  String? progressInputError)  $default,) {final _that = this;
switch (_that) {
case _LibraryState():
return $default(_that.status,_that.books,_that.filter,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.isMutating,_that.errorMessage,_that.progressCurrentPageInput,_that.progressTotalPagesInput,_that.progressInputError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LibraryLoadStatus status,  List<LibraryBook> books,  LibraryFilter filter,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  bool isMutating,  String? errorMessage,  String progressCurrentPageInput,  String progressTotalPagesInput,  String? progressInputError)?  $default,) {final _that = this;
switch (_that) {
case _LibraryState() when $default != null:
return $default(_that.status,_that.books,_that.filter,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.isMutating,_that.errorMessage,_that.progressCurrentPageInput,_that.progressTotalPagesInput,_that.progressInputError);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryState extends LibraryState {
  const _LibraryState({this.status = LibraryLoadStatus.initial, final  List<LibraryBook> books = const [], this.filter = LibraryFilter.all, this.searchQuery = '', this.searchHasFocus = false, this.searchHasText = false, this.isMutating = false, this.errorMessage, this.progressCurrentPageInput = '', this.progressTotalPagesInput = '', this.progressInputError}): _books = books,super._();
  

@override@JsonKey() final  LibraryLoadStatus status;
 final  List<LibraryBook> _books;
@override@JsonKey() List<LibraryBook> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

@override@JsonKey() final  LibraryFilter filter;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool searchHasFocus;
@override@JsonKey() final  bool searchHasText;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;
@override@JsonKey() final  String progressCurrentPageInput;
@override@JsonKey() final  String progressTotalPagesInput;
@override final  String? progressInputError;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryStateCopyWith<_LibraryState> get copyWith => __$LibraryStateCopyWithImpl<_LibraryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._books, _books)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.progressCurrentPageInput, progressCurrentPageInput) || other.progressCurrentPageInput == progressCurrentPageInput)&&(identical(other.progressTotalPagesInput, progressTotalPagesInput) || other.progressTotalPagesInput == progressTotalPagesInput)&&(identical(other.progressInputError, progressInputError) || other.progressInputError == progressInputError));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_books),filter,searchQuery,searchHasFocus,searchHasText,isMutating,errorMessage,progressCurrentPageInput,progressTotalPagesInput,progressInputError);

@override
String toString() {
  return 'LibraryState(status: $status, books: $books, filter: $filter, searchQuery: $searchQuery, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, isMutating: $isMutating, errorMessage: $errorMessage, progressCurrentPageInput: $progressCurrentPageInput, progressTotalPagesInput: $progressTotalPagesInput, progressInputError: $progressInputError)';
}


}

/// @nodoc
abstract mixin class _$LibraryStateCopyWith<$Res> implements $LibraryStateCopyWith<$Res> {
  factory _$LibraryStateCopyWith(_LibraryState value, $Res Function(_LibraryState) _then) = __$LibraryStateCopyWithImpl;
@override @useResult
$Res call({
 LibraryLoadStatus status, List<LibraryBook> books, LibraryFilter filter, String searchQuery, bool searchHasFocus, bool searchHasText, bool isMutating, String? errorMessage, String progressCurrentPageInput, String progressTotalPagesInput, String? progressInputError
});




}
/// @nodoc
class __$LibraryStateCopyWithImpl<$Res>
    implements _$LibraryStateCopyWith<$Res> {
  __$LibraryStateCopyWithImpl(this._self, this._then);

  final _LibraryState _self;
  final $Res Function(_LibraryState) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? books = null,Object? filter = null,Object? searchQuery = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? isMutating = null,Object? errorMessage = freezed,Object? progressCurrentPageInput = null,Object? progressTotalPagesInput = null,Object? progressInputError = freezed,}) {
  return _then(_LibraryState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LibraryLoadStatus,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<LibraryBook>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as LibraryFilter,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,progressCurrentPageInput: null == progressCurrentPageInput ? _self.progressCurrentPageInput : progressCurrentPageInput // ignore: cast_nullable_to_non_nullable
as String,progressTotalPagesInput: null == progressTotalPagesInput ? _self.progressTotalPagesInput : progressTotalPagesInput // ignore: cast_nullable_to_non_nullable
as String,progressInputError: freezed == progressInputError ? _self.progressInputError : progressInputError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
