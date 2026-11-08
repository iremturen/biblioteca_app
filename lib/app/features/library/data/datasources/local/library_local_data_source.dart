import '../../../../../../core/services/json_cache_store.dart';
import '../../dto/library_book_dto.dart';

/// Kullanıcının kitaplık listesini cihazda saklar.
class LibraryLocalDataSource {
  const LibraryLocalDataSource(this._cacheStore);

  final JsonCacheStore _cacheStore;

  List<LibraryBookDto>? readBooks(String userId) {
    final cached = _cacheStore.read(
      _cacheKey(userId),
      decode: (json) => (json['books'] as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(LibraryBookDto.fromJson)
          .toList(),
    );
    return cached?.value;
  }

  Future<void> writeBooks(String userId, List<LibraryBookDto> books) =>
      _cacheStore.write(
        _cacheKey(userId),
        books,
        encode: (items) => {
          'books': items.map((book) => book.toJson()).toList(),
        },
      );

  Future<void> deleteBooks(String userId) =>
      _cacheStore.delete(_cacheKey(userId));

  String _cacheKey(String userId) => 'library_books_${userId}_v1';
}
