/// Keşif alanında kullanılan temel iş modelidir.
class ExploreCategory {
  final String id;

  /// Kullanıcıya tek kategori olarak gösterilecek Open Library konu anahtarları.
  final List<String> subjectKeys;

  const ExploreCategory({required this.id, required this.subjectKeys});
}
