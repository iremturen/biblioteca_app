import '../../../../../../core/services/json_cache_store.dart';
import '../../dto/book_detail_dto.dart';

class BookDetailLocalDataSource {
  const BookDetailLocalDataSource(this._cacheStore);

  static const cacheDuration = Duration(hours: 24);

  final JsonCacheStore _cacheStore;

  CachedJsonEntry<BookDetailDto>? read(String workId) =>
      _cacheStore.read(_cacheKey(workId), decode: BookDetailDto.fromCache);

  Future<void> write(String requestedWorkId, BookDetailDto detail) =>
      _cacheStore.write(
        _cacheKey(requestedWorkId),
        detail,
        encode: (value) => value.toJson(),
      );

  String _cacheKey(String workId) => 'book_detail_${workId}_v1';
}
