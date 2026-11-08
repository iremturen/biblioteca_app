// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityState {

 CommunityStatus get status; List<BookReviewPost> get posts; String get query; bool get searchHasFocus; bool get searchHasText; String? get errorMessage; CommunityReaderStatus get readerStatus; List<LibraryBook> get readerBooks; List<BookReviewPost> get readerReviews; String? get readerErrorMessage;
/// Create a copy of CommunityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityStateCopyWith<CommunityState> get copyWith => _$CommunityStateCopyWithImpl<CommunityState>(this as CommunityState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.posts, posts)&&(identical(other.query, query) || other.query == query)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.readerStatus, readerStatus) || other.readerStatus == readerStatus)&&const DeepCollectionEquality().equals(other.readerBooks, readerBooks)&&const DeepCollectionEquality().equals(other.readerReviews, readerReviews)&&(identical(other.readerErrorMessage, readerErrorMessage) || other.readerErrorMessage == readerErrorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(posts),query,searchHasFocus,searchHasText,errorMessage,readerStatus,const DeepCollectionEquality().hash(readerBooks),const DeepCollectionEquality().hash(readerReviews),readerErrorMessage);

@override
String toString() {
  return 'CommunityState(status: $status, posts: $posts, query: $query, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, errorMessage: $errorMessage, readerStatus: $readerStatus, readerBooks: $readerBooks, readerReviews: $readerReviews, readerErrorMessage: $readerErrorMessage)';
}


}

/// @nodoc
abstract mixin class $CommunityStateCopyWith<$Res>  {
  factory $CommunityStateCopyWith(CommunityState value, $Res Function(CommunityState) _then) = _$CommunityStateCopyWithImpl;
@useResult
$Res call({
 CommunityStatus status, List<BookReviewPost> posts, String query, bool searchHasFocus, bool searchHasText, String? errorMessage, CommunityReaderStatus readerStatus, List<LibraryBook> readerBooks, List<BookReviewPost> readerReviews, String? readerErrorMessage
});




}
/// @nodoc
class _$CommunityStateCopyWithImpl<$Res>
    implements $CommunityStateCopyWith<$Res> {
  _$CommunityStateCopyWithImpl(this._self, this._then);

  final CommunityState _self;
  final $Res Function(CommunityState) _then;

/// Create a copy of CommunityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? posts = null,Object? query = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? errorMessage = freezed,Object? readerStatus = null,Object? readerBooks = null,Object? readerReviews = null,Object? readerErrorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityStatus,posts: null == posts ? _self.posts : posts // ignore: cast_nullable_to_non_nullable
as List<BookReviewPost>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,readerStatus: null == readerStatus ? _self.readerStatus : readerStatus // ignore: cast_nullable_to_non_nullable
as CommunityReaderStatus,readerBooks: null == readerBooks ? _self.readerBooks : readerBooks // ignore: cast_nullable_to_non_nullable
as List<LibraryBook>,readerReviews: null == readerReviews ? _self.readerReviews : readerReviews // ignore: cast_nullable_to_non_nullable
as List<BookReviewPost>,readerErrorMessage: freezed == readerErrorMessage ? _self.readerErrorMessage : readerErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityState].
extension CommunityStatePatterns on CommunityState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommunityStatus status,  List<BookReviewPost> posts,  String query,  bool searchHasFocus,  bool searchHasText,  String? errorMessage,  CommunityReaderStatus readerStatus,  List<LibraryBook> readerBooks,  List<BookReviewPost> readerReviews,  String? readerErrorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityState() when $default != null:
return $default(_that.status,_that.posts,_that.query,_that.searchHasFocus,_that.searchHasText,_that.errorMessage,_that.readerStatus,_that.readerBooks,_that.readerReviews,_that.readerErrorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommunityStatus status,  List<BookReviewPost> posts,  String query,  bool searchHasFocus,  bool searchHasText,  String? errorMessage,  CommunityReaderStatus readerStatus,  List<LibraryBook> readerBooks,  List<BookReviewPost> readerReviews,  String? readerErrorMessage)  $default,) {final _that = this;
switch (_that) {
case _CommunityState():
return $default(_that.status,_that.posts,_that.query,_that.searchHasFocus,_that.searchHasText,_that.errorMessage,_that.readerStatus,_that.readerBooks,_that.readerReviews,_that.readerErrorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommunityStatus status,  List<BookReviewPost> posts,  String query,  bool searchHasFocus,  bool searchHasText,  String? errorMessage,  CommunityReaderStatus readerStatus,  List<LibraryBook> readerBooks,  List<BookReviewPost> readerReviews,  String? readerErrorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CommunityState() when $default != null:
return $default(_that.status,_that.posts,_that.query,_that.searchHasFocus,_that.searchHasText,_that.errorMessage,_that.readerStatus,_that.readerBooks,_that.readerReviews,_that.readerErrorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityState implements CommunityState {
  const _CommunityState({this.status = CommunityStatus.initial, final  List<BookReviewPost> posts = const [], this.query = '', this.searchHasFocus = false, this.searchHasText = false, this.errorMessage, this.readerStatus = CommunityReaderStatus.initial, final  List<LibraryBook> readerBooks = const [], final  List<BookReviewPost> readerReviews = const [], this.readerErrorMessage}): _posts = posts,_readerBooks = readerBooks,_readerReviews = readerReviews;
  

@override@JsonKey() final  CommunityStatus status;
 final  List<BookReviewPost> _posts;
@override@JsonKey() List<BookReviewPost> get posts {
  if (_posts is EqualUnmodifiableListView) return _posts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_posts);
}

@override@JsonKey() final  String query;
@override@JsonKey() final  bool searchHasFocus;
@override@JsonKey() final  bool searchHasText;
@override final  String? errorMessage;
@override@JsonKey() final  CommunityReaderStatus readerStatus;
 final  List<LibraryBook> _readerBooks;
@override@JsonKey() List<LibraryBook> get readerBooks {
  if (_readerBooks is EqualUnmodifiableListView) return _readerBooks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_readerBooks);
}

 final  List<BookReviewPost> _readerReviews;
@override@JsonKey() List<BookReviewPost> get readerReviews {
  if (_readerReviews is EqualUnmodifiableListView) return _readerReviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_readerReviews);
}

@override final  String? readerErrorMessage;

/// Create a copy of CommunityState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityStateCopyWith<_CommunityState> get copyWith => __$CommunityStateCopyWithImpl<_CommunityState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._posts, _posts)&&(identical(other.query, query) || other.query == query)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.readerStatus, readerStatus) || other.readerStatus == readerStatus)&&const DeepCollectionEquality().equals(other._readerBooks, _readerBooks)&&const DeepCollectionEquality().equals(other._readerReviews, _readerReviews)&&(identical(other.readerErrorMessage, readerErrorMessage) || other.readerErrorMessage == readerErrorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_posts),query,searchHasFocus,searchHasText,errorMessage,readerStatus,const DeepCollectionEquality().hash(_readerBooks),const DeepCollectionEquality().hash(_readerReviews),readerErrorMessage);

@override
String toString() {
  return 'CommunityState(status: $status, posts: $posts, query: $query, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, errorMessage: $errorMessage, readerStatus: $readerStatus, readerBooks: $readerBooks, readerReviews: $readerReviews, readerErrorMessage: $readerErrorMessage)';
}


}

/// @nodoc
abstract mixin class _$CommunityStateCopyWith<$Res> implements $CommunityStateCopyWith<$Res> {
  factory _$CommunityStateCopyWith(_CommunityState value, $Res Function(_CommunityState) _then) = __$CommunityStateCopyWithImpl;
@override @useResult
$Res call({
 CommunityStatus status, List<BookReviewPost> posts, String query, bool searchHasFocus, bool searchHasText, String? errorMessage, CommunityReaderStatus readerStatus, List<LibraryBook> readerBooks, List<BookReviewPost> readerReviews, String? readerErrorMessage
});




}
/// @nodoc
class __$CommunityStateCopyWithImpl<$Res>
    implements _$CommunityStateCopyWith<$Res> {
  __$CommunityStateCopyWithImpl(this._self, this._then);

  final _CommunityState _self;
  final $Res Function(_CommunityState) _then;

/// Create a copy of CommunityState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? posts = null,Object? query = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? errorMessage = freezed,Object? readerStatus = null,Object? readerBooks = null,Object? readerReviews = null,Object? readerErrorMessage = freezed,}) {
  return _then(_CommunityState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityStatus,posts: null == posts ? _self._posts : posts // ignore: cast_nullable_to_non_nullable
as List<BookReviewPost>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,readerStatus: null == readerStatus ? _self.readerStatus : readerStatus // ignore: cast_nullable_to_non_nullable
as CommunityReaderStatus,readerBooks: null == readerBooks ? _self._readerBooks : readerBooks // ignore: cast_nullable_to_non_nullable
as List<LibraryBook>,readerReviews: null == readerReviews ? _self._readerReviews : readerReviews // ignore: cast_nullable_to_non_nullable
as List<BookReviewPost>,readerErrorMessage: freezed == readerErrorMessage ? _self.readerErrorMessage : readerErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
