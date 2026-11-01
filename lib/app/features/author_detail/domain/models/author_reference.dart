/// Yazar detayı alanında kullanılan temel iş modelidir.
class AuthorReference {
  const AuthorReference({required this.authorId, required this.name});

  final String authorId;
  final String name;

  @override
  bool operator ==(Object other) {
    return other is AuthorReference &&
        other.authorId == authorId &&
        other.name == name;
  }

  @override
  int get hashCode => Object.hash(authorId, name);
}
