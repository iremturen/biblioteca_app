abstract final class OpenLibraryCoverUrl {
  OpenLibraryCoverUrl._();

  /// Builds a medium-sized cover URL from an Open Library cover ID.
  ///
  /// Zero and negative IDs mean the work has no cover, so no URL is built.
  static String? fromCoverId(int? coverId) {
    if (coverId == null || coverId <= 0) return null;
    return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
  }
}
