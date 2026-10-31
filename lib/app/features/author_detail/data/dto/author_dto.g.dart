// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthorDto _$AuthorDtoFromJson(Map<String, dynamic> json) => _AuthorDto(
  authorId: json['authorId'] == null ? '' : stringOrEmpty(json['authorId']),
  name: json['name'] == null ? '' : stringOrEmpty(json['name']),
  bio: json['bio'] as String?,
  birthDate: json['birthDate'] as String?,
  deathDate: json['deathDate'] as String?,
  hasPhoto: json['hasPhoto'] as bool? ?? false,
);

Map<String, dynamic> _$AuthorDtoToJson(_AuthorDto instance) =>
    <String, dynamic>{
      'authorId': instance.authorId,
      'name': instance.name,
      'bio': instance.bio,
      'birthDate': instance.birthDate,
      'deathDate': instance.deathDate,
      'hasPhoto': instance.hasPhoto,
    };
