/// Yazar detayı alanında kullanılan temel iş modelidir.
class Author {
  const Author({
    required this.authorId,
    required this.name,
    this.bio,
    this.birthDate,
    this.deathDate,
    this.photoUrl,
  });

  final String authorId;
  final String name;
  final String? bio;
  final String? birthDate;
  final String? deathDate;
  final String? photoUrl;

  @override
  bool operator ==(Object other) {
    return other is Author &&
        other.authorId == authorId &&
        other.name == name &&
        other.bio == bio &&
        other.birthDate == birthDate &&
        other.deathDate == deathDate &&
        other.photoUrl == photoUrl;
  }

  @override
  int get hashCode =>
      Object.hash(authorId, name, bio, birthDate, deathDate, photoUrl);
}
