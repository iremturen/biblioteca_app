// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookDetailState {

 BookDetailStatus get status; BookSummary? get summary; BookDetail? get detail; String? get errorMessage; bool get isDescriptionExpanded; BookDetailReviewsStatus get reviewsStatus; List<BookReviewPost> get reviews; String? get reviewsErrorMessage;
/// Create a copy of BookDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookDetailStateCopyWith<BookDetailState> get copyWith => _$BookDetailStateCopyWithImpl<BookDetailState>(this as BookDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isDescriptionExpanded, isDescriptionExpanded) || other.isDescriptionExpanded == isDescriptionExpanded)&&(identical(other.reviewsStatus, reviewsStatus) || other.reviewsStatus == reviewsStatus)&&const DeepCollectionEquality().equals(other.reviews, reviews)&&(identical(other.reviewsErrorMessage, reviewsErrorMessage) || other.reviewsErrorMessage == reviewsErrorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,summary,detail,errorMessage,isDescriptionExpanded,reviewsStatus,const DeepCollectionEquality().hash(reviews),reviewsErrorMessage);

@override
String toString() {
  return 'BookDetailState(status: $status, summary: $summary, detail: $detail, errorMessage: $errorMessage, isDescriptionExpanded: $isDescriptionExpanded, reviewsStatus: $reviewsStatus, reviews: $reviews, reviewsErrorMessage: $reviewsErrorMessage)';
}


}

/// @nodoc
abstract mixin class $BookDetailStateCopyWith<$Res>  {
  factory $BookDetailStateCopyWith(BookDetailState value, $Res Function(BookDetailState) _then) = _$BookDetailStateCopyWithImpl;
@useResult
$Res call({
 BookDetailStatus status, BookSummary? summary, BookDetail? detail, String? errorMessage, bool isDescriptionExpanded, BookDetailReviewsStatus reviewsStatus, List<BookReviewPost> reviews, String? reviewsErrorMessage
});




}
/// @nodoc
class _$BookDetailStateCopyWithImpl<$Res>
    implements $BookDetailStateCopyWith<$Res> {
  _$BookDetailStateCopyWithImpl(this._self, this._then);

  final BookDetailState _self;
  final $Res Function(BookDetailState) _then;

/// Create a copy of BookDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? summary = freezed,Object? detail = freezed,Object? errorMessage = freezed,Object? isDescriptionExpanded = null,Object? reviewsStatus = null,Object? reviews = null,Object? reviewsErrorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookDetailStatus,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BookSummary?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as BookDetail?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isDescriptionExpanded: null == isDescriptionExpanded ? _self.isDescriptionExpanded : isDescriptionExpanded // ignore: cast_nullable_to_non_nullable
as bool,
reviewsStatus: null == reviewsStatus ? _self.reviewsStatus : reviewsStatus // ignore: cast_nullable_to_non_nullable
as BookDetailReviewsStatus,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<BookReviewPost>,reviewsErrorMessage: freezed == reviewsErrorMessage ? _self.reviewsErrorMessage : reviewsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookDetailState].
extension BookDetailStatePatterns on BookDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookDetailState value)  $default,){
final _that = this;
switch (_that) {
case _BookDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _BookDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookDetailStatus status,  BookSummary? summary,  BookDetail? detail,  String? errorMessage, bool isDescriptionExpanded, BookDetailReviewsStatus reviewsStatus, List<BookReviewPost> reviews, String? reviewsErrorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookDetailState() when $default != null:
  return $default(_that.status,_that.summary,_that.detail,_that.errorMessage,_that.isDescriptionExpanded,_that.reviewsStatus,_that.reviews,_that.reviewsErrorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookDetailStatus status,  BookSummary? summary,  BookDetail? detail,  String? errorMessage, bool isDescriptionExpanded, BookDetailReviewsStatus reviewsStatus, List<BookReviewPost> reviews, String? reviewsErrorMessage)  $default,) {final _that = this;
switch (_that) {
case _BookDetailState():
return $default(_that.status,_that.summary,_that.detail,_that.errorMessage,_that.isDescriptionExpanded,_that.reviewsStatus,_that.reviews,_that.reviewsErrorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookDetailStatus status,  BookSummary? summary,  BookDetail? detail,  String? errorMessage, bool isDescriptionExpanded, BookDetailReviewsStatus reviewsStatus, List<BookReviewPost> reviews, String? reviewsErrorMessage)?  $default,) {final _that = this;
switch (_that) {
case _BookDetailState() when $default != null:
return $default(_that.status,_that.summary,_that.detail,_that.errorMessage,_that.isDescriptionExpanded,_that.reviewsStatus,_that.reviews,_that.reviewsErrorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _BookDetailState implements BookDetailState {
  const _BookDetailState({this.status = BookDetailStatus.initial, this.summary, this.detail, this.errorMessage, this.isDescriptionExpanded = false, this.reviewsStatus = BookDetailReviewsStatus.initial, this.reviews = const [], this.reviewsErrorMessage});
  

@override@JsonKey() final  BookDetailStatus status;
@override final  BookSummary? summary;
@override final  BookDetail? detail;
@override final  String? errorMessage;
@override@JsonKey() final bool isDescriptionExpanded;
@override@JsonKey() final BookDetailReviewsStatus reviewsStatus;
@override@JsonKey() final List<BookReviewPost> reviews;
@override final String? reviewsErrorMessage;

/// Create a copy of BookDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookDetailStateCopyWith<_BookDetailState> get copyWith => __$BookDetailStateCopyWithImpl<_BookDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isDescriptionExpanded, isDescriptionExpanded) || other.isDescriptionExpanded == isDescriptionExpanded)&&(identical(other.reviewsStatus, reviewsStatus) || other.reviewsStatus == reviewsStatus)&&const DeepCollectionEquality().equals(other.reviews, reviews)&&(identical(other.reviewsErrorMessage, reviewsErrorMessage) || other.reviewsErrorMessage == reviewsErrorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,summary,detail,errorMessage,isDescriptionExpanded,reviewsStatus,const DeepCollectionEquality().hash(reviews),reviewsErrorMessage);

@override
String toString() {
  return 'BookDetailState(status: $status, summary: $summary, detail: $detail, errorMessage: $errorMessage, isDescriptionExpanded: $isDescriptionExpanded, reviewsStatus: $reviewsStatus, reviews: $reviews, reviewsErrorMessage: $reviewsErrorMessage)';
}


}

/// @nodoc
abstract mixin class _$BookDetailStateCopyWith<$Res> implements $BookDetailStateCopyWith<$Res> {
  factory _$BookDetailStateCopyWith(_BookDetailState value, $Res Function(_BookDetailState) _then) = __$BookDetailStateCopyWithImpl;
@override @useResult
$Res call({
 BookDetailStatus status, BookSummary? summary, BookDetail? detail, String? errorMessage, bool isDescriptionExpanded, BookDetailReviewsStatus reviewsStatus, List<BookReviewPost> reviews, String? reviewsErrorMessage
});




}
/// @nodoc
class __$BookDetailStateCopyWithImpl<$Res>
    implements _$BookDetailStateCopyWith<$Res> {
  __$BookDetailStateCopyWithImpl(this._self, this._then);

  final _BookDetailState _self;
  final $Res Function(_BookDetailState) _then;

/// Create a copy of BookDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? summary = freezed,Object? detail = freezed,Object? errorMessage = freezed,Object? isDescriptionExpanded = null,Object? reviewsStatus = null,Object? reviews = null,Object? reviewsErrorMessage = freezed,}) {
  return _then(_BookDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookDetailStatus,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BookSummary?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as BookDetail?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isDescriptionExpanded: null == isDescriptionExpanded ? _self.isDescriptionExpanded : isDescriptionExpanded // ignore: cast_nullable_to_non_nullable
as bool,
reviewsStatus: null == reviewsStatus ? _self.reviewsStatus : reviewsStatus // ignore: cast_nullable_to_non_nullable
as BookDetailReviewsStatus,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<BookReviewPost>,reviewsErrorMessage: freezed == reviewsErrorMessage ? _self.reviewsErrorMessage : reviewsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
