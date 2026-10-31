// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'author_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthorDetailState {

 AuthorReference get reference; AuthorDetailStatus get status; Author? get author; List<BookSummary> get works; bool get isLoadingWorks; bool get isLoadingMore; bool get hasReachedEnd; int get nextOffset; String? get errorMessage; String? get worksErrorMessage; bool get isBioExpanded;
/// Create a copy of AuthorDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorDetailStateCopyWith<AuthorDetailState> get copyWith => _$AuthorDetailStateCopyWithImpl<AuthorDetailState>(this as AuthorDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorDetailState&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.status, status) || other.status == status)&&(identical(other.author, author) || other.author == author)&&const DeepCollectionEquality().equals(other.works, works)&&(identical(other.isLoadingWorks, isLoadingWorks) || other.isLoadingWorks == isLoadingWorks)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.hasReachedEnd, hasReachedEnd) || other.hasReachedEnd == hasReachedEnd)&&(identical(other.nextOffset, nextOffset) || other.nextOffset == nextOffset)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.worksErrorMessage, worksErrorMessage) || other.worksErrorMessage == worksErrorMessage)&&(identical(other.isBioExpanded, isBioExpanded) || other.isBioExpanded == isBioExpanded));
}


@override
int get hashCode => Object.hash(runtimeType,reference,status,author,const DeepCollectionEquality().hash(works),isLoadingWorks,isLoadingMore,hasReachedEnd,nextOffset,errorMessage,worksErrorMessage,isBioExpanded);

@override
String toString() {
  return 'AuthorDetailState(reference: $reference, status: $status, author: $author, works: $works, isLoadingWorks: $isLoadingWorks, isLoadingMore: $isLoadingMore, hasReachedEnd: $hasReachedEnd, nextOffset: $nextOffset, errorMessage: $errorMessage, worksErrorMessage: $worksErrorMessage, isBioExpanded: $isBioExpanded)';
}


}

/// @nodoc
abstract mixin class $AuthorDetailStateCopyWith<$Res>  {
  factory $AuthorDetailStateCopyWith(AuthorDetailState value, $Res Function(AuthorDetailState) _then) = _$AuthorDetailStateCopyWithImpl;
@useResult
$Res call({
 AuthorReference reference, AuthorDetailStatus status, Author? author, List<BookSummary> works, bool isLoadingWorks, bool isLoadingMore, bool hasReachedEnd, int nextOffset, String? errorMessage, String? worksErrorMessage, bool isBioExpanded
});




}
/// @nodoc
class _$AuthorDetailStateCopyWithImpl<$Res>
    implements $AuthorDetailStateCopyWith<$Res> {
  _$AuthorDetailStateCopyWithImpl(this._self, this._then);

  final AuthorDetailState _self;
  final $Res Function(AuthorDetailState) _then;

/// Create a copy of AuthorDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reference = null,Object? status = null,Object? author = freezed,Object? works = null,Object? isLoadingWorks = null,Object? isLoadingMore = null,Object? hasReachedEnd = null,Object? nextOffset = null,Object? errorMessage = freezed,Object? worksErrorMessage = freezed,Object? isBioExpanded = null,}) {
  return _then(_self.copyWith(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as AuthorReference,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthorDetailStatus,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as Author?,works: null == works ? _self.works : works // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,isLoadingWorks: null == isLoadingWorks ? _self.isLoadingWorks : isLoadingWorks // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasReachedEnd: null == hasReachedEnd ? _self.hasReachedEnd : hasReachedEnd // ignore: cast_nullable_to_non_nullable
as bool,nextOffset: null == nextOffset ? _self.nextOffset : nextOffset // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,worksErrorMessage: freezed == worksErrorMessage ? _self.worksErrorMessage : worksErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,isBioExpanded: null == isBioExpanded ? _self.isBioExpanded : isBioExpanded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthorDetailState].
extension AuthorDetailStatePatterns on AuthorDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorDetailState value)  $default,){
final _that = this;
switch (_that) {
case _AuthorDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthorReference reference,  AuthorDetailStatus status,  Author? author,  List<BookSummary> works,  bool isLoadingWorks,  bool isLoadingMore,  bool hasReachedEnd,  int nextOffset,  String? errorMessage,  String? worksErrorMessage,  bool isBioExpanded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorDetailState() when $default != null:
return $default(_that.reference,_that.status,_that.author,_that.works,_that.isLoadingWorks,_that.isLoadingMore,_that.hasReachedEnd,_that.nextOffset,_that.errorMessage,_that.worksErrorMessage,_that.isBioExpanded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthorReference reference,  AuthorDetailStatus status,  Author? author,  List<BookSummary> works,  bool isLoadingWorks,  bool isLoadingMore,  bool hasReachedEnd,  int nextOffset,  String? errorMessage,  String? worksErrorMessage,  bool isBioExpanded)  $default,) {final _that = this;
switch (_that) {
case _AuthorDetailState():
return $default(_that.reference,_that.status,_that.author,_that.works,_that.isLoadingWorks,_that.isLoadingMore,_that.hasReachedEnd,_that.nextOffset,_that.errorMessage,_that.worksErrorMessage,_that.isBioExpanded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthorReference reference,  AuthorDetailStatus status,  Author? author,  List<BookSummary> works,  bool isLoadingWorks,  bool isLoadingMore,  bool hasReachedEnd,  int nextOffset,  String? errorMessage,  String? worksErrorMessage,  bool isBioExpanded)?  $default,) {final _that = this;
switch (_that) {
case _AuthorDetailState() when $default != null:
return $default(_that.reference,_that.status,_that.author,_that.works,_that.isLoadingWorks,_that.isLoadingMore,_that.hasReachedEnd,_that.nextOffset,_that.errorMessage,_that.worksErrorMessage,_that.isBioExpanded);case _:
  return null;

}
}

}

/// @nodoc


class _AuthorDetailState implements AuthorDetailState {
  const _AuthorDetailState({required this.reference, this.status = AuthorDetailStatus.initial, this.author, final  List<BookSummary> works = const [], this.isLoadingWorks = false, this.isLoadingMore = false, this.hasReachedEnd = false, this.nextOffset = 0, this.errorMessage, this.worksErrorMessage, this.isBioExpanded = false}): _works = works;
  

@override final  AuthorReference reference;
@override@JsonKey() final  AuthorDetailStatus status;
@override final  Author? author;
 final  List<BookSummary> _works;
@override@JsonKey() List<BookSummary> get works {
  if (_works is EqualUnmodifiableListView) return _works;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_works);
}

@override@JsonKey() final  bool isLoadingWorks;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool hasReachedEnd;
@override@JsonKey() final  int nextOffset;
@override final  String? errorMessage;
@override final  String? worksErrorMessage;
@override@JsonKey() final  bool isBioExpanded;

/// Create a copy of AuthorDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorDetailStateCopyWith<_AuthorDetailState> get copyWith => __$AuthorDetailStateCopyWithImpl<_AuthorDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorDetailState&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.status, status) || other.status == status)&&(identical(other.author, author) || other.author == author)&&const DeepCollectionEquality().equals(other._works, _works)&&(identical(other.isLoadingWorks, isLoadingWorks) || other.isLoadingWorks == isLoadingWorks)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.hasReachedEnd, hasReachedEnd) || other.hasReachedEnd == hasReachedEnd)&&(identical(other.nextOffset, nextOffset) || other.nextOffset == nextOffset)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.worksErrorMessage, worksErrorMessage) || other.worksErrorMessage == worksErrorMessage)&&(identical(other.isBioExpanded, isBioExpanded) || other.isBioExpanded == isBioExpanded));
}


@override
int get hashCode => Object.hash(runtimeType,reference,status,author,const DeepCollectionEquality().hash(_works),isLoadingWorks,isLoadingMore,hasReachedEnd,nextOffset,errorMessage,worksErrorMessage,isBioExpanded);

@override
String toString() {
  return 'AuthorDetailState(reference: $reference, status: $status, author: $author, works: $works, isLoadingWorks: $isLoadingWorks, isLoadingMore: $isLoadingMore, hasReachedEnd: $hasReachedEnd, nextOffset: $nextOffset, errorMessage: $errorMessage, worksErrorMessage: $worksErrorMessage, isBioExpanded: $isBioExpanded)';
}


}

/// @nodoc
abstract mixin class _$AuthorDetailStateCopyWith<$Res> implements $AuthorDetailStateCopyWith<$Res> {
  factory _$AuthorDetailStateCopyWith(_AuthorDetailState value, $Res Function(_AuthorDetailState) _then) = __$AuthorDetailStateCopyWithImpl;
@override @useResult
$Res call({
 AuthorReference reference, AuthorDetailStatus status, Author? author, List<BookSummary> works, bool isLoadingWorks, bool isLoadingMore, bool hasReachedEnd, int nextOffset, String? errorMessage, String? worksErrorMessage, bool isBioExpanded
});




}
/// @nodoc
class __$AuthorDetailStateCopyWithImpl<$Res>
    implements _$AuthorDetailStateCopyWith<$Res> {
  __$AuthorDetailStateCopyWithImpl(this._self, this._then);

  final _AuthorDetailState _self;
  final $Res Function(_AuthorDetailState) _then;

/// Create a copy of AuthorDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reference = null,Object? status = null,Object? author = freezed,Object? works = null,Object? isLoadingWorks = null,Object? isLoadingMore = null,Object? hasReachedEnd = null,Object? nextOffset = null,Object? errorMessage = freezed,Object? worksErrorMessage = freezed,Object? isBioExpanded = null,}) {
  return _then(_AuthorDetailState(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as AuthorReference,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthorDetailStatus,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as Author?,works: null == works ? _self._works : works // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,isLoadingWorks: null == isLoadingWorks ? _self.isLoadingWorks : isLoadingWorks // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasReachedEnd: null == hasReachedEnd ? _self.hasReachedEnd : hasReachedEnd // ignore: cast_nullable_to_non_nullable
as bool,nextOffset: null == nextOffset ? _self.nextOffset : nextOffset // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,worksErrorMessage: freezed == worksErrorMessage ? _self.worksErrorMessage : worksErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,isBioExpanded: null == isBioExpanded ? _self.isBioExpanded : isBioExpanded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
