// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'author_works_page_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthorWorkDto {

@JsonKey(fromJson: stringOrEmpty) String get workId;@JsonKey(fromJson: stringOrEmpty) String get title;@JsonKey(fromJson: stringOrEmpty) String get authorId;@JsonKey(fromJson: intOrNull) int? get coverId;@JsonKey(fromJson: intOrNull) int? get firstPublishYear;
/// Create a copy of AuthorWorkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorWorkDtoCopyWith<AuthorWorkDto> get copyWith => _$AuthorWorkDtoCopyWithImpl<AuthorWorkDto>(this as AuthorWorkDto, _$identity);

  /// Serializes this AuthorWorkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorWorkDto&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.title, title) || other.title == title)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.firstPublishYear, firstPublishYear) || other.firstPublishYear == firstPublishYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,workId,title,authorId,coverId,firstPublishYear);

@override
String toString() {
  return 'AuthorWorkDto(workId: $workId, title: $title, authorId: $authorId, coverId: $coverId, firstPublishYear: $firstPublishYear)';
}


}

/// @nodoc
abstract mixin class $AuthorWorkDtoCopyWith<$Res>  {
  factory $AuthorWorkDtoCopyWith(AuthorWorkDto value, $Res Function(AuthorWorkDto) _then) = _$AuthorWorkDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String workId,@JsonKey(fromJson: stringOrEmpty) String title,@JsonKey(fromJson: stringOrEmpty) String authorId,@JsonKey(fromJson: intOrNull) int? coverId,@JsonKey(fromJson: intOrNull) int? firstPublishYear
});




}
/// @nodoc
class _$AuthorWorkDtoCopyWithImpl<$Res>
    implements $AuthorWorkDtoCopyWith<$Res> {
  _$AuthorWorkDtoCopyWithImpl(this._self, this._then);

  final AuthorWorkDto _self;
  final $Res Function(AuthorWorkDto) _then;

/// Create a copy of AuthorWorkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workId = null,Object? title = null,Object? authorId = null,Object? coverId = freezed,Object? firstPublishYear = freezed,}) {
  return _then(_self.copyWith(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,firstPublishYear: freezed == firstPublishYear ? _self.firstPublishYear : firstPublishYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthorWorkDto].
extension AuthorWorkDtoPatterns on AuthorWorkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorWorkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorWorkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorWorkDto value)  $default,){
final _that = this;
switch (_that) {
case _AuthorWorkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorWorkDto value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorWorkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String workId, @JsonKey(fromJson: stringOrEmpty)  String title, @JsonKey(fromJson: stringOrEmpty)  String authorId, @JsonKey(fromJson: intOrNull)  int? coverId, @JsonKey(fromJson: intOrNull)  int? firstPublishYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorWorkDto() when $default != null:
return $default(_that.workId,_that.title,_that.authorId,_that.coverId,_that.firstPublishYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String workId, @JsonKey(fromJson: stringOrEmpty)  String title, @JsonKey(fromJson: stringOrEmpty)  String authorId, @JsonKey(fromJson: intOrNull)  int? coverId, @JsonKey(fromJson: intOrNull)  int? firstPublishYear)  $default,) {final _that = this;
switch (_that) {
case _AuthorWorkDto():
return $default(_that.workId,_that.title,_that.authorId,_that.coverId,_that.firstPublishYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringOrEmpty)  String workId, @JsonKey(fromJson: stringOrEmpty)  String title, @JsonKey(fromJson: stringOrEmpty)  String authorId, @JsonKey(fromJson: intOrNull)  int? coverId, @JsonKey(fromJson: intOrNull)  int? firstPublishYear)?  $default,) {final _that = this;
switch (_that) {
case _AuthorWorkDto() when $default != null:
return $default(_that.workId,_that.title,_that.authorId,_that.coverId,_that.firstPublishYear);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthorWorkDto extends AuthorWorkDto {
  const _AuthorWorkDto({@JsonKey(fromJson: stringOrEmpty) this.workId = '', @JsonKey(fromJson: stringOrEmpty) this.title = '', @JsonKey(fromJson: stringOrEmpty) this.authorId = '', @JsonKey(fromJson: intOrNull) this.coverId, @JsonKey(fromJson: intOrNull) this.firstPublishYear}): super._();
  factory _AuthorWorkDto.fromJson(Map<String, dynamic> json) => _$AuthorWorkDtoFromJson(json);

@override@JsonKey(fromJson: stringOrEmpty) final  String workId;
@override@JsonKey(fromJson: stringOrEmpty) final  String title;
@override@JsonKey(fromJson: stringOrEmpty) final  String authorId;
@override@JsonKey(fromJson: intOrNull) final  int? coverId;
@override@JsonKey(fromJson: intOrNull) final  int? firstPublishYear;

/// Create a copy of AuthorWorkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorWorkDtoCopyWith<_AuthorWorkDto> get copyWith => __$AuthorWorkDtoCopyWithImpl<_AuthorWorkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorWorkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorWorkDto&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.title, title) || other.title == title)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.firstPublishYear, firstPublishYear) || other.firstPublishYear == firstPublishYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,workId,title,authorId,coverId,firstPublishYear);

@override
String toString() {
  return 'AuthorWorkDto(workId: $workId, title: $title, authorId: $authorId, coverId: $coverId, firstPublishYear: $firstPublishYear)';
}


}

/// @nodoc
abstract mixin class _$AuthorWorkDtoCopyWith<$Res> implements $AuthorWorkDtoCopyWith<$Res> {
  factory _$AuthorWorkDtoCopyWith(_AuthorWorkDto value, $Res Function(_AuthorWorkDto) _then) = __$AuthorWorkDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String workId,@JsonKey(fromJson: stringOrEmpty) String title,@JsonKey(fromJson: stringOrEmpty) String authorId,@JsonKey(fromJson: intOrNull) int? coverId,@JsonKey(fromJson: intOrNull) int? firstPublishYear
});




}
/// @nodoc
class __$AuthorWorkDtoCopyWithImpl<$Res>
    implements _$AuthorWorkDtoCopyWith<$Res> {
  __$AuthorWorkDtoCopyWithImpl(this._self, this._then);

  final _AuthorWorkDto _self;
  final $Res Function(_AuthorWorkDto) _then;

/// Create a copy of AuthorWorkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workId = null,Object? title = null,Object? authorId = null,Object? coverId = freezed,Object? firstPublishYear = freezed,}) {
  return _then(_AuthorWorkDto(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,firstPublishYear: freezed == firstPublishYear ? _self.firstPublishYear : firstPublishYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AuthorWorksPageDto {

 List<AuthorWorkDto> get books; int get nextOffset; bool get hasMore;
/// Create a copy of AuthorWorksPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorWorksPageDtoCopyWith<AuthorWorksPageDto> get copyWith => _$AuthorWorksPageDtoCopyWithImpl<AuthorWorksPageDto>(this as AuthorWorksPageDto, _$identity);

  /// Serializes this AuthorWorksPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorWorksPageDto&&const DeepCollectionEquality().equals(other.books, books)&&(identical(other.nextOffset, nextOffset) || other.nextOffset == nextOffset)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(books),nextOffset,hasMore);

@override
String toString() {
  return 'AuthorWorksPageDto(books: $books, nextOffset: $nextOffset, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class $AuthorWorksPageDtoCopyWith<$Res>  {
  factory $AuthorWorksPageDtoCopyWith(AuthorWorksPageDto value, $Res Function(AuthorWorksPageDto) _then) = _$AuthorWorksPageDtoCopyWithImpl;
@useResult
$Res call({
 List<AuthorWorkDto> books, int nextOffset, bool hasMore
});




}
/// @nodoc
class _$AuthorWorksPageDtoCopyWithImpl<$Res>
    implements $AuthorWorksPageDtoCopyWith<$Res> {
  _$AuthorWorksPageDtoCopyWithImpl(this._self, this._then);

  final AuthorWorksPageDto _self;
  final $Res Function(AuthorWorksPageDto) _then;

/// Create a copy of AuthorWorksPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? books = null,Object? nextOffset = null,Object? hasMore = null,}) {
  return _then(_self.copyWith(
books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<AuthorWorkDto>,nextOffset: null == nextOffset ? _self.nextOffset : nextOffset // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthorWorksPageDto].
extension AuthorWorksPageDtoPatterns on AuthorWorksPageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorWorksPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorWorksPageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorWorksPageDto value)  $default,){
final _that = this;
switch (_that) {
case _AuthorWorksPageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorWorksPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorWorksPageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AuthorWorkDto> books,  int nextOffset,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorWorksPageDto() when $default != null:
return $default(_that.books,_that.nextOffset,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AuthorWorkDto> books,  int nextOffset,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _AuthorWorksPageDto():
return $default(_that.books,_that.nextOffset,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AuthorWorkDto> books,  int nextOffset,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _AuthorWorksPageDto() when $default != null:
return $default(_that.books,_that.nextOffset,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthorWorksPageDto extends AuthorWorksPageDto {
  const _AuthorWorksPageDto({final  List<AuthorWorkDto> books = const [], this.nextOffset = 0, this.hasMore = false}): _books = books,super._();
  factory _AuthorWorksPageDto.fromJson(Map<String, dynamic> json) => _$AuthorWorksPageDtoFromJson(json);

 final  List<AuthorWorkDto> _books;
@override@JsonKey() List<AuthorWorkDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

@override@JsonKey() final  int nextOffset;
@override@JsonKey() final  bool hasMore;

/// Create a copy of AuthorWorksPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorWorksPageDtoCopyWith<_AuthorWorksPageDto> get copyWith => __$AuthorWorksPageDtoCopyWithImpl<_AuthorWorksPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorWorksPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorWorksPageDto&&const DeepCollectionEquality().equals(other._books, _books)&&(identical(other.nextOffset, nextOffset) || other.nextOffset == nextOffset)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_books),nextOffset,hasMore);

@override
String toString() {
  return 'AuthorWorksPageDto(books: $books, nextOffset: $nextOffset, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$AuthorWorksPageDtoCopyWith<$Res> implements $AuthorWorksPageDtoCopyWith<$Res> {
  factory _$AuthorWorksPageDtoCopyWith(_AuthorWorksPageDto value, $Res Function(_AuthorWorksPageDto) _then) = __$AuthorWorksPageDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AuthorWorkDto> books, int nextOffset, bool hasMore
});




}
/// @nodoc
class __$AuthorWorksPageDtoCopyWithImpl<$Res>
    implements _$AuthorWorksPageDtoCopyWith<$Res> {
  __$AuthorWorksPageDtoCopyWithImpl(this._self, this._then);

  final _AuthorWorksPageDto _self;
  final $Res Function(_AuthorWorksPageDto) _then;

/// Create a copy of AuthorWorksPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? books = null,Object? nextOffset = null,Object? hasMore = null,}) {
  return _then(_AuthorWorksPageDto(
books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<AuthorWorkDto>,nextOffset: null == nextOffset ? _self.nextOffset : nextOffset // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
