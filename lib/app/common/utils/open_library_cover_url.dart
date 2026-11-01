abstract final class OpenLibraryCoverUrl {
  OpenLibraryCoverUrl._();

  /// Open Library kapak kimliğinden orta boy görsel adresi üretir.
  /// Kimlik sıfır veya negatifse kapak yok kabul edilir ve adres üretilmez.
  static String? fromCoverId(int? coverId) {
    if (coverId == null || coverId <= 0) return null;
    return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
  }
}
