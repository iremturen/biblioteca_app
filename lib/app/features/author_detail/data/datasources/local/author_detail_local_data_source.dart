import '../../../../../../core/services/json_cache_store.dart';
import '../../dto/author_dto.dart';
import '../../dto/author_works_page_dto.dart';

/// Yazar detayı verilerini yerel önbellekten okur ve yazar.
class AuthorDetailLocalDataSource {
  const AuthorDetailLocalDataSource(this._cacheStore);

  static const cacheDuration = Duration(hours: 24);

  final JsonCacheStore _cacheStore;

  CachedJsonEntry<AuthorDto>? readAuthor(String authorId) =>
      _cacheStore.read(_authorKey(authorId), decode: AuthorDto.fromJson);

  Future<void> writeAuthor(AuthorDto author) => _cacheStore.write(
    _authorKey(author.authorId),
    author,
    encode: (value) => value.toJson(),
  );

  CachedJsonEntry<AuthorWorksPageDto>? readWorks(String authorId, int offset) =>
      _cacheStore.read(
        _worksKey(authorId, offset),
        decode: AuthorWorksPageDto.fromJson,
      );

  Future<void> writeWorks(
    String authorId,
    int offset,
    AuthorWorksPageDto page,
  ) => _cacheStore.write(
    _worksKey(authorId, offset),
    page,
    encode: (value) => value.toJson(),
  );

  String _authorKey(String authorId) => 'author_detail_${authorId}_v1';

  String _worksKey(String authorId, int offset) =>
      'author_works_${authorId}_${offset}_v1';
}
