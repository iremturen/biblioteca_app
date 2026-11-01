/// Open Library anahtarlarından work ve author öneklerini ayıklar.
abstract final class OpenLibraryIds {
  OpenLibraryIds._();

  static const workPrefix = '/works/';
  static const authorPrefix = '/authors/';

  static String withoutPrefix(String key, String prefix) {
    if (!key.startsWith(prefix)) return key;
    return key.substring(prefix.length);
  }
}
