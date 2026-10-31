// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trending_book_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrendingBookDto {

@JsonKey(fromJson: stringOrEmpty) String get key;@JsonKey(fromJson: _trendingTitle) String get title;@JsonKey(name: 'author_name', fromJson: stringList) List<String> get authorNames;@JsonKey(name: 'author_key', fromJson: stringList) List<String> get authorKeys;@JsonKey(name: 'cover_i', fromJson: intOrNull) int? get coverId;@JsonKey(name: 'first_publish_year', fromJson: intOrNull) int? get firstPublishYear;
/// Create a copy of TrendingBookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendingBookDtoCopyWith<TrendingBookDto> get copyWith => _$TrendingBookDtoCopyWithImpl<TrendingBookDto>(this as TrendingBookDto, _$identity);

  /// Serializes this TrendingBookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrendingBookDto&&(identical(other.key, key) || other.key == key)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.authorNames, authorNames)&&const DeepCollectionEquality().equals(other.authorKeys, authorKeys)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.firstPublishYear, firstPublishYear) || other.firstPublishYear == firstPublishYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,title,const DeepCollectionEquality().hash(authorNames),const DeepCollectionEquality().hash(authorKeys),coverId,firstPublishYear);

@override
String toString() {
  return 'TrendingBookDto(key: $key, title: $title, authorNames: $authorNames, authorKeys: $authorKeys, coverId: $coverId, firstPublishYear: $firstPublishYear)';
}


}

/// @nodoc
abstract mixin class $TrendingBookDtoCopyWith<$Res>  {
  factory $TrendingBookDtoCopyWith(TrendingBookDto value, $Res Function(TrendingBookDto) _then) = _$TrendingBookDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String key,@JsonKey(fromJson: _trendingTitle) String title,@JsonKey(name: 'author_name', fromJson: stringList) List<String> authorNames,@JsonKey(name: 'author_key', fromJson: stringList) List<String> authorKeys,@JsonKey(name: 'cover_i', fromJson: intOrNull) int? coverId,@JsonKey(name: 'first_publish_year', fromJson: intOrNull) int? firstPublishYear
});




}
/// @nodoc
class _$TrendingBookDtoCopyWithImpl<$Res>
    implements $TrendingBookDtoCopyWith<$Res> {
  _$TrendingBookDtoCopyWithImpl(this._self, this._then);

  final TrendingBookDto _self;
  final $Res Function(TrendingBookDto) _then;

/// Create a copy of TrendingBookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? title = null,Object? authorNames = null,Object? authorKeys = null,Object? coverId = freezed,Object? firstPublishYear = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authorNames: null == authorNames ? _self.authorNames : authorNames // ignore: cast_nullable_to_non_nullable
as List<String>,authorKeys: null == authorKeys ? _self.authorKeys : authorKeys // ignore: cast_nullable_to_non_nullable
as List<String>,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,firstPublishYear: freezed == firstPublishYear ? _self.firstPublishYear : firstPublishYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrendingBookDto].
extension TrendingBookDtoPatterns on TrendingBookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrendingBookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrendingBookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrendingBookDto value)  $default,){
final _that = this;
switch (_that) {
case _TrendingBookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrendingBookDto value)?  $default,){
final _that = this;
switch (_that) {
case _TrendingBookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String key, @JsonKey(fromJson: _trendingTitle)  String title, @JsonKey(name: 'author_name', fromJson: stringList)  List<String> authorNames, @JsonKey(name: 'author_key', fromJson: stringList)  List<String> authorKeys, @JsonKey(name: 'cover_i', fromJson: intOrNull)  int? coverId, @JsonKey(name: 'first_publish_year', fromJson: intOrNull)  int? firstPublishYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrendingBookDto() when $default != null:
return $default(_that.key,_that.title,_that.authorNames,_that.authorKeys,_that.coverId,_that.firstPublishYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String key, @JsonKey(fromJson: _trendingTitle)  String title, @JsonKey(name: 'author_name', fromJson: stringList)  List<String> authorNames, @JsonKey(name: 'author_key', fromJson: stringList)  List<String> authorKeys, @JsonKey(name: 'cover_i', fromJson: intOrNull)  int? coverId, @JsonKey(name: 'first_publish_year', fromJson: intOrNull)  int? firstPublishYear)  $default,) {final _that = this;
switch (_that) {
case _TrendingBookDto():
return $default(_that.key,_that.title,_that.authorNames,_that.authorKeys,_that.coverId,_that.firstPublishYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringOrEmpty)  String key, @JsonKey(fromJson: _trendingTitle)  String title, @JsonKey(name: 'author_name', fromJson: stringList)  List<String> authorNames, @JsonKey(name: 'author_key', fromJson: stringList)  List<String> authorKeys, @JsonKey(name: 'cover_i', fromJson: intOrNull)  int? coverId, @JsonKey(name: 'first_publish_year', fromJson: intOrNull)  int? firstPublishYear)?  $default,) {final _that = this;
switch (_that) {
case _TrendingBookDto() when $default != null:
return $default(_that.key,_that.title,_that.authorNames,_that.authorKeys,_that.coverId,_that.firstPublishYear);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrendingBookDto extends TrendingBookDto {
  const _TrendingBookDto({@JsonKey(fromJson: stringOrEmpty) this.key = '', @JsonKey(fromJson: _trendingTitle) this.title = AppStrings.exploreUntitledBook, @JsonKey(name: 'author_name', fromJson: stringList) final  List<String> authorNames = const [], @JsonKey(name: 'author_key', fromJson: stringList) final  List<String> authorKeys = const [], @JsonKey(name: 'cover_i', fromJson: intOrNull) this.coverId, @JsonKey(name: 'first_publish_year', fromJson: intOrNull) this.firstPublishYear}): _authorNames = authorNames,_authorKeys = authorKeys,super._();
  factory _TrendingBookDto.fromJson(Map<String, dynamic> json) => _$TrendingBookDtoFromJson(json);

@override@JsonKey(fromJson: stringOrEmpty) final  String key;
@override@JsonKey(fromJson: _trendingTitle) final  String title;
 final  List<String> _authorNames;
@override@JsonKey(name: 'author_name', fromJson: stringList) List<String> get authorNames {
  if (_authorNames is EqualUnmodifiableListView) return _authorNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authorNames);
}

 final  List<String> _authorKeys;
@override@JsonKey(name: 'author_key', fromJson: stringList) List<String> get authorKeys {
  if (_authorKeys is EqualUnmodifiableListView) return _authorKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authorKeys);
}

@override@JsonKey(name: 'cover_i', fromJson: intOrNull) final  int? coverId;
@override@JsonKey(name: 'first_publish_year', fromJson: intOrNull) final  int? firstPublishYear;

/// Create a copy of TrendingBookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendingBookDtoCopyWith<_TrendingBookDto> get copyWith => __$TrendingBookDtoCopyWithImpl<_TrendingBookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendingBookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrendingBookDto&&(identical(other.key, key) || other.key == key)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._authorNames, _authorNames)&&const DeepCollectionEquality().equals(other._authorKeys, _authorKeys)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.firstPublishYear, firstPublishYear) || other.firstPublishYear == firstPublishYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,title,const DeepCollectionEquality().hash(_authorNames),const DeepCollectionEquality().hash(_authorKeys),coverId,firstPublishYear);

@override
String toString() {
  return 'TrendingBookDto(key: $key, title: $title, authorNames: $authorNames, authorKeys: $authorKeys, coverId: $coverId, firstPublishYear: $firstPublishYear)';
}


}

/// @nodoc
abstract mixin class _$TrendingBookDtoCopyWith<$Res> implements $TrendingBookDtoCopyWith<$Res> {
  factory _$TrendingBookDtoCopyWith(_TrendingBookDto value, $Res Function(_TrendingBookDto) _then) = __$TrendingBookDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String key,@JsonKey(fromJson: _trendingTitle) String title,@JsonKey(name: 'author_name', fromJson: stringList) List<String> authorNames,@JsonKey(name: 'author_key', fromJson: stringList) List<String> authorKeys,@JsonKey(name: 'cover_i', fromJson: intOrNull) int? coverId,@JsonKey(name: 'first_publish_year', fromJson: intOrNull) int? firstPublishYear
});




}
/// @nodoc
class __$TrendingBookDtoCopyWithImpl<$Res>
    implements _$TrendingBookDtoCopyWith<$Res> {
  __$TrendingBookDtoCopyWithImpl(this._self, this._then);

  final _TrendingBookDto _self;
  final $Res Function(_TrendingBookDto) _then;

/// Create a copy of TrendingBookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? title = null,Object? authorNames = null,Object? authorKeys = null,Object? coverId = freezed,Object? firstPublishYear = freezed,}) {
  return _then(_TrendingBookDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authorNames: null == authorNames ? _self._authorNames : authorNames // ignore: cast_nullable_to_non_nullable
as List<String>,authorKeys: null == authorKeys ? _self._authorKeys : authorKeys // ignore: cast_nullable_to_non_nullable
as List<String>,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,firstPublishYear: freezed == firstPublishYear ? _self.firstPublishYear : firstPublishYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
