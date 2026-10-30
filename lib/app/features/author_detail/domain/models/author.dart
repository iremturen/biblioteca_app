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
}
