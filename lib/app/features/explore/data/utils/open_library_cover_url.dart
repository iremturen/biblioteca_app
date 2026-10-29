abstract final class OpenLibraryCoverUrl {
  OpenLibraryCoverUrl._();

  /// Open Library kapak kimliğini orta boyutlu kapak URL'sine dönüştürür.
  static String? fromCoverId(int? coverId) {
    if (coverId == null) return null;
    return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
  }
}
