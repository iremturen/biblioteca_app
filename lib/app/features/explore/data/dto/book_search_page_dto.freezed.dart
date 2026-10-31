// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_search_page_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookSearchPageDto {

@JsonKey(name: 'numFound', fromJson: intOrZero) int get totalCount;@JsonKey(name: 'docs', fromJson: _trendingBooks) List<TrendingBookDto> get books;
/// Create a copy of BookSearchPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookSearchPageDtoCopyWith<BookSearchPageDto> get copyWith => _$BookSearchPageDtoCopyWithImpl<BookSearchPageDto>(this as BookSearchPageDto, _$identity);

  /// Serializes this BookSearchPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookSearchPageDto&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&const DeepCollectionEquality().equals(other.books, books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCount,const DeepCollectionEquality().hash(books));

@override
String toString() {
  return 'BookSearchPageDto(totalCount: $totalCount, books: $books)';
}


}

/// @nodoc
abstract mixin class $BookSearchPageDtoCopyWith<$Res>  {
  factory $BookSearchPageDtoCopyWith(BookSearchPageDto value, $Res Function(BookSearchPageDto) _then) = _$BookSearchPageDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'numFound', fromJson: intOrZero) int totalCount,@JsonKey(name: 'docs', fromJson: _trendingBooks) List<TrendingBookDto> books
});




}
/// @nodoc
class _$BookSearchPageDtoCopyWithImpl<$Res>
    implements $BookSearchPageDtoCopyWith<$Res> {
  _$BookSearchPageDtoCopyWithImpl(this._self, this._then);

  final BookSearchPageDto _self;
  final $Res Function(BookSearchPageDto) _then;

/// Create a copy of BookSearchPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalCount = null,Object? books = null,}) {
  return _then(_self.copyWith(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<TrendingBookDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [BookSearchPageDto].
extension BookSearchPageDtoPatterns on BookSearchPageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookSearchPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookSearchPageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookSearchPageDto value)  $default,){
final _that = this;
switch (_that) {
case _BookSearchPageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookSearchPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _BookSearchPageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'numFound', fromJson: intOrZero)  int totalCount, @JsonKey(name: 'docs', fromJson: _trendingBooks)  List<TrendingBookDto> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookSearchPageDto() when $default != null:
return $default(_that.totalCount,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'numFound', fromJson: intOrZero)  int totalCount, @JsonKey(name: 'docs', fromJson: _trendingBooks)  List<TrendingBookDto> books)  $default,) {final _that = this;
switch (_that) {
case _BookSearchPageDto():
return $default(_that.totalCount,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'numFound', fromJson: intOrZero)  int totalCount, @JsonKey(name: 'docs', fromJson: _trendingBooks)  List<TrendingBookDto> books)?  $default,) {final _that = this;
switch (_that) {
case _BookSearchPageDto() when $default != null:
return $default(_that.totalCount,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookSearchPageDto extends BookSearchPageDto {
  const _BookSearchPageDto({@JsonKey(name: 'numFound', fromJson: intOrZero) this.totalCount = 0, @JsonKey(name: 'docs', fromJson: _trendingBooks) final  List<TrendingBookDto> books = const []}): _books = books,super._();
  factory _BookSearchPageDto.fromJson(Map<String, dynamic> json) => _$BookSearchPageDtoFromJson(json);

@override@JsonKey(name: 'numFound', fromJson: intOrZero) final  int totalCount;
 final  List<TrendingBookDto> _books;
@override@JsonKey(name: 'docs', fromJson: _trendingBooks) List<TrendingBookDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of BookSearchPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookSearchPageDtoCopyWith<_BookSearchPageDto> get copyWith => __$BookSearchPageDtoCopyWithImpl<_BookSearchPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookSearchPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookSearchPageDto&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&const DeepCollectionEquality().equals(other._books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCount,const DeepCollectionEquality().hash(_books));

@override
String toString() {
  return 'BookSearchPageDto(totalCount: $totalCount, books: $books)';
}


}

/// @nodoc
abstract mixin class _$BookSearchPageDtoCopyWith<$Res> implements $BookSearchPageDtoCopyWith<$Res> {
  factory _$BookSearchPageDtoCopyWith(_BookSearchPageDto value, $Res Function(_BookSearchPageDto) _then) = __$BookSearchPageDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'numFound', fromJson: intOrZero) int totalCount,@JsonKey(name: 'docs', fromJson: _trendingBooks) List<TrendingBookDto> books
});




}
/// @nodoc
class __$BookSearchPageDtoCopyWithImpl<$Res>
    implements _$BookSearchPageDtoCopyWith<$Res> {
  __$BookSearchPageDtoCopyWithImpl(this._self, this._then);

  final _BookSearchPageDto _self;
  final $Res Function(_BookSearchPageDto) _then;

/// Create a copy of BookSearchPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalCount = null,Object? books = null,}) {
  return _then(_BookSearchPageDto(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<TrendingBookDto>,
  ));
}


}

// dart format on
