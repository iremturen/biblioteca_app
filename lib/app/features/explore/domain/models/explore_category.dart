class ExploreCategory {
  const ExploreCategory({required this.id, required this.subjectKeys});

  final String id;

  /// Open Library subject keys to combine under one user-facing category.
  final List<String> subjectKeys;
}
