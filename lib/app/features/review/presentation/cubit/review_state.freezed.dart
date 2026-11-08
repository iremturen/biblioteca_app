// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewState {

 bool get isSaving; int get selectedRating; String get noteInput; String get searchQuery; bool get searchHasFocus; bool get searchHasText; String? get errorMessage;
/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewStateCopyWith<ReviewState> get copyWith => _$ReviewStateCopyWithImpl<ReviewState>(this as ReviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewState&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.selectedRating, selectedRating) || other.selectedRating == selectedRating)&&(identical(other.noteInput, noteInput) || other.noteInput == noteInput)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isSaving,selectedRating,noteInput,searchQuery,searchHasFocus,searchHasText,errorMessage);

@override
String toString() {
  return 'ReviewState(isSaving: $isSaving, selectedRating: $selectedRating, noteInput: $noteInput, searchQuery: $searchQuery, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ReviewStateCopyWith<$Res>  {
  factory $ReviewStateCopyWith(ReviewState value, $Res Function(ReviewState) _then) = _$ReviewStateCopyWithImpl;
@useResult
$Res call({
 bool isSaving, int selectedRating, String noteInput, String searchQuery, bool searchHasFocus, bool searchHasText, String? errorMessage
});




}
/// @nodoc
class _$ReviewStateCopyWithImpl<$Res>
    implements $ReviewStateCopyWith<$Res> {
  _$ReviewStateCopyWithImpl(this._self, this._then);

  final ReviewState _self;
  final $Res Function(ReviewState) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isSaving = null,Object? selectedRating = null,Object? noteInput = null,Object? searchQuery = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,selectedRating: null == selectedRating ? _self.selectedRating : selectedRating // ignore: cast_nullable_to_non_nullable
as int,noteInput: null == noteInput ? _self.noteInput : noteInput // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewState].
extension ReviewStatePatterns on ReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewState value)  $default,){
final _that = this;
switch (_that) {
case _ReviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewState value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isSaving,  int selectedRating,  String noteInput,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
return $default(_that.isSaving,_that.selectedRating,_that.noteInput,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isSaving,  int selectedRating,  String noteInput,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ReviewState():
return $default(_that.isSaving,_that.selectedRating,_that.noteInput,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isSaving,  int selectedRating,  String noteInput,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
return $default(_that.isSaving,_that.selectedRating,_that.noteInput,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewState implements ReviewState {
  const _ReviewState({this.isSaving = false, this.selectedRating = 0, this.noteInput = '', this.searchQuery = '', this.searchHasFocus = false, this.searchHasText = false, this.errorMessage});
  

@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  int selectedRating;
@override@JsonKey() final  String noteInput;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool searchHasFocus;
@override@JsonKey() final  bool searchHasText;
@override final  String? errorMessage;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewStateCopyWith<_ReviewState> get copyWith => __$ReviewStateCopyWithImpl<_ReviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewState&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.selectedRating, selectedRating) || other.selectedRating == selectedRating)&&(identical(other.noteInput, noteInput) || other.noteInput == noteInput)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isSaving,selectedRating,noteInput,searchQuery,searchHasFocus,searchHasText,errorMessage);

@override
String toString() {
  return 'ReviewState(isSaving: $isSaving, selectedRating: $selectedRating, noteInput: $noteInput, searchQuery: $searchQuery, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ReviewStateCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory _$ReviewStateCopyWith(_ReviewState value, $Res Function(_ReviewState) _then) = __$ReviewStateCopyWithImpl;
@override @useResult
$Res call({
 bool isSaving, int selectedRating, String noteInput, String searchQuery, bool searchHasFocus, bool searchHasText, String? errorMessage
});




}
/// @nodoc
class __$ReviewStateCopyWithImpl<$Res>
    implements _$ReviewStateCopyWith<$Res> {
  __$ReviewStateCopyWithImpl(this._self, this._then);

  final _ReviewState _self;
  final $Res Function(_ReviewState) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isSaving = null,Object? selectedRating = null,Object? noteInput = null,Object? searchQuery = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? errorMessage = freezed,}) {
  return _then(_ReviewState(
isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,selectedRating: null == selectedRating ? _self.selectedRating : selectedRating // ignore: cast_nullable_to_non_nullable
as int,noteInput: null == noteInput ? _self.noteInput : noteInput // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
