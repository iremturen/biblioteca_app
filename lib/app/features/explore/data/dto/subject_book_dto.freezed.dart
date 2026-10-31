// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subject_book_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubjectBookDto {

@JsonKey(fromJson: stringOrEmpty) String get key;@JsonKey(fromJson: stringOrEmpty) String get title;@JsonKey(fromJson: stringList) List<String> get authorNames;@JsonKey(fromJson: stringList) List<String> get authorKeys;@JsonKey(fromJson: intOrNull) int? get coverId;
/// Create a copy of SubjectBookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectBookDtoCopyWith<SubjectBookDto> get copyWith => _$SubjectBookDtoCopyWithImpl<SubjectBookDto>(this as SubjectBookDto, _$identity);

  /// Serializes this SubjectBookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectBookDto&&(identical(other.key, key) || other.key == key)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.authorNames, authorNames)&&const DeepCollectionEquality().equals(other.authorKeys, authorKeys)&&(identical(other.coverId, coverId) || other.coverId == coverId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,title,const DeepCollectionEquality().hash(authorNames),const DeepCollectionEquality().hash(authorKeys),coverId);

@override
String toString() {
  return 'SubjectBookDto(key: $key, title: $title, authorNames: $authorNames, authorKeys: $authorKeys, coverId: $coverId)';
}


}

/// @nodoc
abstract mixin class $SubjectBookDtoCopyWith<$Res>  {
  factory $SubjectBookDtoCopyWith(SubjectBookDto value, $Res Function(SubjectBookDto) _then) = _$SubjectBookDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String key,@JsonKey(fromJson: stringOrEmpty) String title,@JsonKey(fromJson: stringList) List<String> authorNames,@JsonKey(fromJson: stringList) List<String> authorKeys,@JsonKey(fromJson: intOrNull) int? coverId
});




}
/// @nodoc
class _$SubjectBookDtoCopyWithImpl<$Res>
    implements $SubjectBookDtoCopyWith<$Res> {
  _$SubjectBookDtoCopyWithImpl(this._self, this._then);

  final SubjectBookDto _self;
  final $Res Function(SubjectBookDto) _then;

/// Create a copy of SubjectBookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? title = null,Object? authorNames = null,Object? authorKeys = null,Object? coverId = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authorNames: null == authorNames ? _self.authorNames : authorNames // ignore: cast_nullable_to_non_nullable
as List<String>,authorKeys: null == authorKeys ? _self.authorKeys : authorKeys // ignore: cast_nullable_to_non_nullable
as List<String>,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubjectBookDto].
extension SubjectBookDtoPatterns on SubjectBookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectBookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectBookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectBookDto value)  $default,){
final _that = this;
switch (_that) {
case _SubjectBookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectBookDto value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectBookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String key, @JsonKey(fromJson: stringOrEmpty)  String title, @JsonKey(fromJson: stringList)  List<String> authorNames, @JsonKey(fromJson: stringList)  List<String> authorKeys, @JsonKey(fromJson: intOrNull)  int? coverId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectBookDto() when $default != null:
return $default(_that.key,_that.title,_that.authorNames,_that.authorKeys,_that.coverId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String key, @JsonKey(fromJson: stringOrEmpty)  String title, @JsonKey(fromJson: stringList)  List<String> authorNames, @JsonKey(fromJson: stringList)  List<String> authorKeys, @JsonKey(fromJson: intOrNull)  int? coverId)  $default,) {final _that = this;
switch (_that) {
case _SubjectBookDto():
return $default(_that.key,_that.title,_that.authorNames,_that.authorKeys,_that.coverId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringOrEmpty)  String key, @JsonKey(fromJson: stringOrEmpty)  String title, @JsonKey(fromJson: stringList)  List<String> authorNames, @JsonKey(fromJson: stringList)  List<String> authorKeys, @JsonKey(fromJson: intOrNull)  int? coverId)?  $default,) {final _that = this;
switch (_that) {
case _SubjectBookDto() when $default != null:
return $default(_that.key,_that.title,_that.authorNames,_that.authorKeys,_that.coverId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectBookDto extends SubjectBookDto {
  const _SubjectBookDto({@JsonKey(fromJson: stringOrEmpty) this.key = '', @JsonKey(fromJson: stringOrEmpty) this.title = '', @JsonKey(fromJson: stringList) final  List<String> authorNames = const [], @JsonKey(fromJson: stringList) final  List<String> authorKeys = const [], @JsonKey(fromJson: intOrNull) this.coverId}): _authorNames = authorNames,_authorKeys = authorKeys,super._();
  factory _SubjectBookDto.fromJson(Map<String, dynamic> json) => _$SubjectBookDtoFromJson(json);

@override@JsonKey(fromJson: stringOrEmpty) final  String key;
@override@JsonKey(fromJson: stringOrEmpty) final  String title;
 final  List<String> _authorNames;
@override@JsonKey(fromJson: stringList) List<String> get authorNames {
  if (_authorNames is EqualUnmodifiableListView) return _authorNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authorNames);
}

 final  List<String> _authorKeys;
@override@JsonKey(fromJson: stringList) List<String> get authorKeys {
  if (_authorKeys is EqualUnmodifiableListView) return _authorKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authorKeys);
}

@override@JsonKey(fromJson: intOrNull) final  int? coverId;

/// Create a copy of SubjectBookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectBookDtoCopyWith<_SubjectBookDto> get copyWith => __$SubjectBookDtoCopyWithImpl<_SubjectBookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectBookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectBookDto&&(identical(other.key, key) || other.key == key)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._authorNames, _authorNames)&&const DeepCollectionEquality().equals(other._authorKeys, _authorKeys)&&(identical(other.coverId, coverId) || other.coverId == coverId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,title,const DeepCollectionEquality().hash(_authorNames),const DeepCollectionEquality().hash(_authorKeys),coverId);

@override
String toString() {
  return 'SubjectBookDto(key: $key, title: $title, authorNames: $authorNames, authorKeys: $authorKeys, coverId: $coverId)';
}


}

/// @nodoc
abstract mixin class _$SubjectBookDtoCopyWith<$Res> implements $SubjectBookDtoCopyWith<$Res> {
  factory _$SubjectBookDtoCopyWith(_SubjectBookDto value, $Res Function(_SubjectBookDto) _then) = __$SubjectBookDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String key,@JsonKey(fromJson: stringOrEmpty) String title,@JsonKey(fromJson: stringList) List<String> authorNames,@JsonKey(fromJson: stringList) List<String> authorKeys,@JsonKey(fromJson: intOrNull) int? coverId
});




}
/// @nodoc
class __$SubjectBookDtoCopyWithImpl<$Res>
    implements _$SubjectBookDtoCopyWith<$Res> {
  __$SubjectBookDtoCopyWithImpl(this._self, this._then);

  final _SubjectBookDto _self;
  final $Res Function(_SubjectBookDto) _then;

/// Create a copy of SubjectBookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? title = null,Object? authorNames = null,Object? authorKeys = null,Object? coverId = freezed,}) {
  return _then(_SubjectBookDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authorNames: null == authorNames ? _self._authorNames : authorNames // ignore: cast_nullable_to_non_nullable
as List<String>,authorKeys: null == authorKeys ? _self._authorKeys : authorKeys // ignore: cast_nullable_to_non_nullable
as List<String>,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$SubjectBooksPageDto {

 List<SubjectBookDto> get books; int get nextOffset; bool get hasMore;
/// Create a copy of SubjectBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectBooksPageDtoCopyWith<SubjectBooksPageDto> get copyWith => _$SubjectBooksPageDtoCopyWithImpl<SubjectBooksPageDto>(this as SubjectBooksPageDto, _$identity);

  /// Serializes this SubjectBooksPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectBooksPageDto&&const DeepCollectionEquality().equals(other.books, books)&&(identical(other.nextOffset, nextOffset) || other.nextOffset == nextOffset)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(books),nextOffset,hasMore);

@override
String toString() {
  return 'SubjectBooksPageDto(books: $books, nextOffset: $nextOffset, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class $SubjectBooksPageDtoCopyWith<$Res>  {
  factory $SubjectBooksPageDtoCopyWith(SubjectBooksPageDto value, $Res Function(SubjectBooksPageDto) _then) = _$SubjectBooksPageDtoCopyWithImpl;
@useResult
$Res call({
 List<SubjectBookDto> books, int nextOffset, bool hasMore
});




}
/// @nodoc
class _$SubjectBooksPageDtoCopyWithImpl<$Res>
    implements $SubjectBooksPageDtoCopyWith<$Res> {
  _$SubjectBooksPageDtoCopyWithImpl(this._self, this._then);

  final SubjectBooksPageDto _self;
  final $Res Function(SubjectBooksPageDto) _then;

/// Create a copy of SubjectBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? books = null,Object? nextOffset = null,Object? hasMore = null,}) {
  return _then(_self.copyWith(
books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<SubjectBookDto>,nextOffset: null == nextOffset ? _self.nextOffset : nextOffset // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SubjectBooksPageDto].
extension SubjectBooksPageDtoPatterns on SubjectBooksPageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectBooksPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectBooksPageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectBooksPageDto value)  $default,){
final _that = this;
switch (_that) {
case _SubjectBooksPageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectBooksPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectBooksPageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SubjectBookDto> books,  int nextOffset,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectBooksPageDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SubjectBookDto> books,  int nextOffset,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _SubjectBooksPageDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SubjectBookDto> books,  int nextOffset,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _SubjectBooksPageDto() when $default != null:
return $default(_that.books,_that.nextOffset,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectBooksPageDto extends SubjectBooksPageDto {
  const _SubjectBooksPageDto({final  List<SubjectBookDto> books = const [], this.nextOffset = 0, this.hasMore = false}): _books = books,super._();
  factory _SubjectBooksPageDto.fromJson(Map<String, dynamic> json) => _$SubjectBooksPageDtoFromJson(json);

 final  List<SubjectBookDto> _books;
@override@JsonKey() List<SubjectBookDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

@override@JsonKey() final  int nextOffset;
@override@JsonKey() final  bool hasMore;

/// Create a copy of SubjectBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectBooksPageDtoCopyWith<_SubjectBooksPageDto> get copyWith => __$SubjectBooksPageDtoCopyWithImpl<_SubjectBooksPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectBooksPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectBooksPageDto&&const DeepCollectionEquality().equals(other._books, _books)&&(identical(other.nextOffset, nextOffset) || other.nextOffset == nextOffset)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_books),nextOffset,hasMore);

@override
String toString() {
  return 'SubjectBooksPageDto(books: $books, nextOffset: $nextOffset, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$SubjectBooksPageDtoCopyWith<$Res> implements $SubjectBooksPageDtoCopyWith<$Res> {
  factory _$SubjectBooksPageDtoCopyWith(_SubjectBooksPageDto value, $Res Function(_SubjectBooksPageDto) _then) = __$SubjectBooksPageDtoCopyWithImpl;
@override @useResult
$Res call({
 List<SubjectBookDto> books, int nextOffset, bool hasMore
});




}
/// @nodoc
class __$SubjectBooksPageDtoCopyWithImpl<$Res>
    implements _$SubjectBooksPageDtoCopyWith<$Res> {
  __$SubjectBooksPageDtoCopyWithImpl(this._self, this._then);

  final _SubjectBooksPageDto _self;
  final $Res Function(_SubjectBooksPageDto) _then;

/// Create a copy of SubjectBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? books = null,Object? nextOffset = null,Object? hasMore = null,}) {
  return _then(_SubjectBooksPageDto(
books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<SubjectBookDto>,nextOffset: null == nextOffset ? _self.nextOffset : nextOffset // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
