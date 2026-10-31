// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookDetailDto {

@JsonKey(fromJson: stringOrEmpty) String get workId;@JsonKey(fromJson: stringOrEmpty) String get title; String? get description;@JsonKey(fromJson: stringList) List<String> get subjects;@JsonKey(fromJson: intOrNull) int? get coverId;@JsonKey(fromJson: stringList) List<String> get authorKeys; String? get firstPublishDate;
/// Create a copy of BookDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookDetailDtoCopyWith<BookDetailDto> get copyWith => _$BookDetailDtoCopyWithImpl<BookDetailDto>(this as BookDetailDto, _$identity);

  /// Serializes this BookDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookDetailDto&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.subjects, subjects)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&const DeepCollectionEquality().equals(other.authorKeys, authorKeys)&&(identical(other.firstPublishDate, firstPublishDate) || other.firstPublishDate == firstPublishDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,workId,title,description,const DeepCollectionEquality().hash(subjects),coverId,const DeepCollectionEquality().hash(authorKeys),firstPublishDate);

@override
String toString() {
  return 'BookDetailDto(workId: $workId, title: $title, description: $description, subjects: $subjects, coverId: $coverId, authorKeys: $authorKeys, firstPublishDate: $firstPublishDate)';
}


}

/// @nodoc
abstract mixin class $BookDetailDtoCopyWith<$Res>  {
  factory $BookDetailDtoCopyWith(BookDetailDto value, $Res Function(BookDetailDto) _then) = _$BookDetailDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String workId,@JsonKey(fromJson: stringOrEmpty) String title, String? description,@JsonKey(fromJson: stringList) List<String> subjects,@JsonKey(fromJson: intOrNull) int? coverId,@JsonKey(fromJson: stringList) List<String> authorKeys, String? firstPublishDate
});




}
/// @nodoc
class _$BookDetailDtoCopyWithImpl<$Res>
    implements $BookDetailDtoCopyWith<$Res> {
  _$BookDetailDtoCopyWithImpl(this._self, this._then);

  final BookDetailDto _self;
  final $Res Function(BookDetailDto) _then;

/// Create a copy of BookDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workId = null,Object? title = null,Object? description = freezed,Object? subjects = null,Object? coverId = freezed,Object? authorKeys = null,Object? firstPublishDate = freezed,}) {
  return _then(_self.copyWith(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<String>,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,authorKeys: null == authorKeys ? _self.authorKeys : authorKeys // ignore: cast_nullable_to_non_nullable
as List<String>,firstPublishDate: freezed == firstPublishDate ? _self.firstPublishDate : firstPublishDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookDetailDto].
extension BookDetailDtoPatterns on BookDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _BookDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _BookDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String workId, @JsonKey(fromJson: stringOrEmpty)  String title,  String? description, @JsonKey(fromJson: stringList)  List<String> subjects, @JsonKey(fromJson: intOrNull)  int? coverId, @JsonKey(fromJson: stringList)  List<String> authorKeys,  String? firstPublishDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookDetailDto() when $default != null:
return $default(_that.workId,_that.title,_that.description,_that.subjects,_that.coverId,_that.authorKeys,_that.firstPublishDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrEmpty)  String workId, @JsonKey(fromJson: stringOrEmpty)  String title,  String? description, @JsonKey(fromJson: stringList)  List<String> subjects, @JsonKey(fromJson: intOrNull)  int? coverId, @JsonKey(fromJson: stringList)  List<String> authorKeys,  String? firstPublishDate)  $default,) {final _that = this;
switch (_that) {
case _BookDetailDto():
return $default(_that.workId,_that.title,_that.description,_that.subjects,_that.coverId,_that.authorKeys,_that.firstPublishDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringOrEmpty)  String workId, @JsonKey(fromJson: stringOrEmpty)  String title,  String? description, @JsonKey(fromJson: stringList)  List<String> subjects, @JsonKey(fromJson: intOrNull)  int? coverId, @JsonKey(fromJson: stringList)  List<String> authorKeys,  String? firstPublishDate)?  $default,) {final _that = this;
switch (_that) {
case _BookDetailDto() when $default != null:
return $default(_that.workId,_that.title,_that.description,_that.subjects,_that.coverId,_that.authorKeys,_that.firstPublishDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookDetailDto extends BookDetailDto {
  const _BookDetailDto({@JsonKey(fromJson: stringOrEmpty) this.workId = '', @JsonKey(fromJson: stringOrEmpty) this.title = '', this.description, @JsonKey(fromJson: stringList) final  List<String> subjects = const [], @JsonKey(fromJson: intOrNull) this.coverId, @JsonKey(fromJson: stringList) final  List<String> authorKeys = const [], this.firstPublishDate}): _subjects = subjects,_authorKeys = authorKeys,super._();
  factory _BookDetailDto.fromJson(Map<String, dynamic> json) => _$BookDetailDtoFromJson(json);

@override@JsonKey(fromJson: stringOrEmpty) final  String workId;
@override@JsonKey(fromJson: stringOrEmpty) final  String title;
@override final  String? description;
 final  List<String> _subjects;
@override@JsonKey(fromJson: stringList) List<String> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

@override@JsonKey(fromJson: intOrNull) final  int? coverId;
 final  List<String> _authorKeys;
@override@JsonKey(fromJson: stringList) List<String> get authorKeys {
  if (_authorKeys is EqualUnmodifiableListView) return _authorKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authorKeys);
}

@override final  String? firstPublishDate;

/// Create a copy of BookDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookDetailDtoCopyWith<_BookDetailDto> get copyWith => __$BookDetailDtoCopyWithImpl<_BookDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookDetailDto&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._subjects, _subjects)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&const DeepCollectionEquality().equals(other._authorKeys, _authorKeys)&&(identical(other.firstPublishDate, firstPublishDate) || other.firstPublishDate == firstPublishDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,workId,title,description,const DeepCollectionEquality().hash(_subjects),coverId,const DeepCollectionEquality().hash(_authorKeys),firstPublishDate);

@override
String toString() {
  return 'BookDetailDto(workId: $workId, title: $title, description: $description, subjects: $subjects, coverId: $coverId, authorKeys: $authorKeys, firstPublishDate: $firstPublishDate)';
}


}

/// @nodoc
abstract mixin class _$BookDetailDtoCopyWith<$Res> implements $BookDetailDtoCopyWith<$Res> {
  factory _$BookDetailDtoCopyWith(_BookDetailDto value, $Res Function(_BookDetailDto) _then) = __$BookDetailDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringOrEmpty) String workId,@JsonKey(fromJson: stringOrEmpty) String title, String? description,@JsonKey(fromJson: stringList) List<String> subjects,@JsonKey(fromJson: intOrNull) int? coverId,@JsonKey(fromJson: stringList) List<String> authorKeys, String? firstPublishDate
});




}
/// @nodoc
class __$BookDetailDtoCopyWithImpl<$Res>
    implements _$BookDetailDtoCopyWith<$Res> {
  __$BookDetailDtoCopyWithImpl(this._self, this._then);

  final _BookDetailDto _self;
  final $Res Function(_BookDetailDto) _then;

/// Create a copy of BookDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workId = null,Object? title = null,Object? description = freezed,Object? subjects = null,Object? coverId = freezed,Object? authorKeys = null,Object? firstPublishDate = freezed,}) {
  return _then(_BookDetailDto(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<String>,coverId: freezed == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as int?,authorKeys: null == authorKeys ? _self._authorKeys : authorKeys // ignore: cast_nullable_to_non_nullable
as List<String>,firstPublishDate: freezed == firstPublishDate ? _self.firstPublishDate : firstPublishDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
