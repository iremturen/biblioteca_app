import '../../domain/models/author.dart';
import '../utils/open_library_author_photo_url.dart';

class AuthorDto {
  const AuthorDto({
    required this.authorId,
    required this.name,
    this.bio,
    this.birthDate,
    this.deathDate,
    this.hasPhoto = false,
  });

  final String authorId;
  final String name;
  final String? bio;
  final String? birthDate;
  final String? deathDate;
  final bool hasPhoto;

  factory AuthorDto.fromJson(String authorId, Map<String, dynamic> json) {
    final photos = json['photos'];
    return AuthorDto(
      authorId: authorId,
      name: json['name'] as String? ?? '',
      bio: _readText(json['bio']),
      birthDate: _readText(json['birth_date']),
      deathDate: _readText(json['death_date']),
      hasPhoto:
          photos is List && photos.any((photo) => photo is num && photo > 0),
    );
  }

  factory AuthorDto.fromCache(Map<String, dynamic> json) =>
      AuthorDto.fromJson(json['authorId'] as String? ?? '', json);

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

  Map<String, Object?> toJson() => {
    'authorId': authorId,
    'name': name,
    'bio': bio,
    'birth_date': birthDate,
    'death_date': deathDate,
    'photos': hasPhoto ? [1] : const [],
  };

  static String? _readText(Object? raw) {
    if (raw is String) return _normalize(raw);
    if (raw is Map<String, dynamic> && raw['value'] is String) {
      return _normalize(raw['value'] as String);
    }
    return null;
  }

  static String? _normalize(String raw) {
    final value = raw.trim();
    return value.isEmpty ? null : value;
  }
}
