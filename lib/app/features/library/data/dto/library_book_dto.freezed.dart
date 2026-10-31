// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_book_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LibraryBookDto {

@BookSummaryConverter() BookSummary get book; LibraryShelfStatus get shelf;@JsonKey(fromJson: intOrZero) int get progressPercent;@JsonKey(fromJson: intOrZero) int get currentPage;@JsonKey(fromJson: intOrNull) int? get totalPages;@NullableDateTimeConverter() DateTime? get finishedAt;@JsonKey(fromJson: intOrNull) int? get rating; String? get note;
/// Create a copy of LibraryBookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryBookDtoCopyWith<LibraryBookDto> get copyWith => _$LibraryBookDtoCopyWithImpl<LibraryBookDto>(this as LibraryBookDto, _$identity);

  /// Serializes this LibraryBookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryBookDto&&(identical(other.book, book) || other.book == book)&&(identical(other.shelf, shelf) || other.shelf == shelf)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,shelf,progressPercent,currentPage,totalPages,finishedAt,rating,note);

@override
String toString() {
  return 'LibraryBookDto(book: $book, shelf: $shelf, progressPercent: $progressPercent, currentPage: $currentPage, totalPages: $totalPages, finishedAt: $finishedAt, rating: $rating, note: $note)';
}


}

/// @nodoc
abstract mixin class $LibraryBookDtoCopyWith<$Res>  {
  factory $LibraryBookDtoCopyWith(LibraryBookDto value, $Res Function(LibraryBookDto) _then) = _$LibraryBookDtoCopyWithImpl;
@useResult
$Res call({
@BookSummaryConverter() BookSummary book, LibraryShelfStatus shelf,@JsonKey(fromJson: intOrZero) int progressPercent,@JsonKey(fromJson: intOrZero) int currentPage,@JsonKey(fromJson: intOrNull) int? totalPages,@NullableDateTimeConverter() DateTime? finishedAt,@JsonKey(fromJson: intOrNull) int? rating, String? note
});




}
/// @nodoc
class _$LibraryBookDtoCopyWithImpl<$Res>
    implements $LibraryBookDtoCopyWith<$Res> {
  _$LibraryBookDtoCopyWithImpl(this._self, this._then);

  final LibraryBookDto _self;
  final $Res Function(LibraryBookDto) _then;

/// Create a copy of LibraryBookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = null,Object? shelf = null,Object? progressPercent = null,Object? currentPage = null,Object? totalPages = freezed,Object? finishedAt = freezed,Object? rating = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as BookSummary,shelf: null == shelf ? _self.shelf : shelf // ignore: cast_nullable_to_non_nullable
as LibraryShelfStatus,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: freezed == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryBookDto].
extension LibraryBookDtoPatterns on LibraryBookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryBookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryBookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryBookDto value)  $default,){
final _that = this;
switch (_that) {
case _LibraryBookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryBookDto value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryBookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@BookSummaryConverter()  BookSummary book,  LibraryShelfStatus shelf, @JsonKey(fromJson: intOrZero)  int progressPercent, @JsonKey(fromJson: intOrZero)  int currentPage, @JsonKey(fromJson: intOrNull)  int? totalPages, @NullableDateTimeConverter()  DateTime? finishedAt, @JsonKey(fromJson: intOrNull)  int? rating,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryBookDto() when $default != null:
return $default(_that.book,_that.shelf,_that.progressPercent,_that.currentPage,_that.totalPages,_that.finishedAt,_that.rating,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@BookSummaryConverter()  BookSummary book,  LibraryShelfStatus shelf, @JsonKey(fromJson: intOrZero)  int progressPercent, @JsonKey(fromJson: intOrZero)  int currentPage, @JsonKey(fromJson: intOrNull)  int? totalPages, @NullableDateTimeConverter()  DateTime? finishedAt, @JsonKey(fromJson: intOrNull)  int? rating,  String? note)  $default,) {final _that = this;
switch (_that) {
case _LibraryBookDto():
return $default(_that.book,_that.shelf,_that.progressPercent,_that.currentPage,_that.totalPages,_that.finishedAt,_that.rating,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@BookSummaryConverter()  BookSummary book,  LibraryShelfStatus shelf, @JsonKey(fromJson: intOrZero)  int progressPercent, @JsonKey(fromJson: intOrZero)  int currentPage, @JsonKey(fromJson: intOrNull)  int? totalPages, @NullableDateTimeConverter()  DateTime? finishedAt, @JsonKey(fromJson: intOrNull)  int? rating,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _LibraryBookDto() when $default != null:
return $default(_that.book,_that.shelf,_that.progressPercent,_that.currentPage,_that.totalPages,_that.finishedAt,_that.rating,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryBookDto extends LibraryBookDto {
  const _LibraryBookDto({@BookSummaryConverter() required this.book, required this.shelf, @JsonKey(fromJson: intOrZero) this.progressPercent = 0, @JsonKey(fromJson: intOrZero) this.currentPage = 0, @JsonKey(fromJson: intOrNull) this.totalPages, @NullableDateTimeConverter() this.finishedAt, @JsonKey(fromJson: intOrNull) this.rating, this.note}): super._();
  factory _LibraryBookDto.fromJson(Map<String, dynamic> json) => _$LibraryBookDtoFromJson(json);

@override@BookSummaryConverter() final  BookSummary book;
@override final  LibraryShelfStatus shelf;
@override@JsonKey(fromJson: intOrZero) final  int progressPercent;
@override@JsonKey(fromJson: intOrZero) final  int currentPage;
@override@JsonKey(fromJson: intOrNull) final  int? totalPages;
@override@NullableDateTimeConverter() final  DateTime? finishedAt;
@override@JsonKey(fromJson: intOrNull) final  int? rating;
@override final  String? note;

/// Create a copy of LibraryBookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryBookDtoCopyWith<_LibraryBookDto> get copyWith => __$LibraryBookDtoCopyWithImpl<_LibraryBookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryBookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryBookDto&&(identical(other.book, book) || other.book == book)&&(identical(other.shelf, shelf) || other.shelf == shelf)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,shelf,progressPercent,currentPage,totalPages,finishedAt,rating,note);

@override
String toString() {
  return 'LibraryBookDto(book: $book, shelf: $shelf, progressPercent: $progressPercent, currentPage: $currentPage, totalPages: $totalPages, finishedAt: $finishedAt, rating: $rating, note: $note)';
}


}

/// @nodoc
abstract mixin class _$LibraryBookDtoCopyWith<$Res> implements $LibraryBookDtoCopyWith<$Res> {
  factory _$LibraryBookDtoCopyWith(_LibraryBookDto value, $Res Function(_LibraryBookDto) _then) = __$LibraryBookDtoCopyWithImpl;
@override @useResult
$Res call({
@BookSummaryConverter() BookSummary book, LibraryShelfStatus shelf,@JsonKey(fromJson: intOrZero) int progressPercent,@JsonKey(fromJson: intOrZero) int currentPage,@JsonKey(fromJson: intOrNull) int? totalPages,@NullableDateTimeConverter() DateTime? finishedAt,@JsonKey(fromJson: intOrNull) int? rating, String? note
});




}
/// @nodoc
class __$LibraryBookDtoCopyWithImpl<$Res>
    implements _$LibraryBookDtoCopyWith<$Res> {
  __$LibraryBookDtoCopyWithImpl(this._self, this._then);

  final _LibraryBookDto _self;
  final $Res Function(_LibraryBookDto) _then;

/// Create a copy of LibraryBookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = null,Object? shelf = null,Object? progressPercent = null,Object? currentPage = null,Object? totalPages = freezed,Object? finishedAt = freezed,Object? rating = freezed,Object? note = freezed,}) {
  return _then(_LibraryBookDto(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as BookSummary,shelf: null == shelf ? _self.shelf : shelf // ignore: cast_nullable_to_non_nullable
as LibraryShelfStatus,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: freezed == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
