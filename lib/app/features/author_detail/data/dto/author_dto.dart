import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/utils/json_values.dart';
import '../../../../common/utils/open_library_text_reader.dart';
import '../../domain/models/author.dart';
import '../utils/open_library_author_photo_url.dart';

part 'author_dto.freezed.dart';
part 'author_dto.g.dart';

Map<String, dynamic> _normalizeAuthor(Map<String, dynamic> json) {
  if (json.containsKey('hasPhoto')) return json;

  final photos = json['photos'];
  return {
    'authorId': json['authorId'],
    'name': json['name'],
    'bio': readOpenLibraryText(json['bio']),
    'birthDate': readOpenLibraryText(json['birthDate'] ?? json['birth_date']),
    'deathDate': readOpenLibraryText(json['deathDate'] ?? json['death_date']),
    'hasPhoto':
        photos is List && photos.any((photo) => photo is num && photo > 0),
  };
}

/// Yazar detayı verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class AuthorDto with _$AuthorDto {
  const AuthorDto._();

  const factory AuthorDto({
    @JsonKey(fromJson: stringOrEmpty) @Default('') String authorId,
    @JsonKey(fromJson: stringOrEmpty) @Default('') String name,
    String? bio,
    String? birthDate,
    String? deathDate,
    @Default(false) bool hasPhoto,
  }) = _AuthorDto;

  factory AuthorDto.fromJson(Map<String, dynamic> json) =>
      _$AuthorDtoFromJson(_normalizeAuthor(json));

  factory AuthorDto.fromResponse(String authorId, Map<String, dynamic> json) =>
      AuthorDto.fromJson({...json, 'authorId': authorId});

  Author toEntity() => Author(
    authorId: authorId,
    name: name,
    bio: bio,
    birthDate: birthDate,
    deathDate: deathDate,
    photoUrl: hasPhoto
        ? OpenLibraryAuthorPhotoUrl.fromAuthorId(authorId)
        : null,
  );
}
