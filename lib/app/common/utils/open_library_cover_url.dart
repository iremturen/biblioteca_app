abstract final class OpenLibraryCoverUrl {
  OpenLibraryCoverUrl._();

  /// Builds a medium-sized cover URL from an Open Library cover ID.
  static String? fromCoverId(int? coverId) {
    if (coverId == null) return null;
    return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
  }
}
