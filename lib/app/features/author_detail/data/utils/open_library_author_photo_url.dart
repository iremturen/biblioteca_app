/// Yazar kimliğinden Open Library fotoğraf adresi üretir.
abstract final class OpenLibraryAuthorPhotoUrl {
  OpenLibraryAuthorPhotoUrl._();

  static String? fromAuthorId(String authorId, {String size = 'M'}) {
    if (authorId.isEmpty) return null;
    return 'https://covers.openlibrary.org/a/olid/$authorId-$size.jpg';
  }
}
