import 'dart:convert';

import '../../../../../../core/services/json_cache_store.dart';
import '../../dto/book_search_page_dto.dart';
import '../../dto/subject_book_dto.dart';
import '../../dto/trending_book_dto.dart';

class ExploreLocalDataSource {
  ExploreLocalDataSource(this._cacheStore);

  static const trendingDuration = Duration(hours: 6);
  static const subjectDuration = Duration(hours: 24);
  static const searchDuration = Duration(hours: 1);

  static const _trendingKey = 'explore_trending_books_v1';

  final JsonCacheStore _cacheStore;

  /// Cache'teki trend kitapları kayıt zamanıyla birlikte okur.
  ///
  /// Kayıt bulunamaz veya okunamazsa `null`, varsa kayıt zamanı ve
  /// [TrendingBookDto] listesini içeren bir [CachedJsonEntry] döndürür.
  CachedJsonEntry<List<TrendingBookDto>>? readTrendingBooks() {
    return _cacheStore.read(
      _trendingKey,
      decode: (json) => (json['books'] as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(TrendingBookDto.fromJson)
          .toList(),
    );
  }

  /// Trend kitaplarını cache JSON biçiminde Hive'a yazar.
  ///
  /// Kayıt zamanı da [JsonCacheStore] tarafından eklenir.
  Future<void> writeTrendingBooks(List<TrendingBookDto> books) {
    return _cacheStore.write(
      _trendingKey,
      books,
      encode: (items) => {'books': items.map(_trendingToJson).toList()},
    );
  }

  /// [query] ve [page] için saklanmış arama sonuçlarını okur.
  ///
  /// Cache kaydı bulunamaz veya çözümlenemezse `null` döndürür.
  CachedJsonEntry<BookSearchPageDto>? readSearchPage(String query, int page) {
    return _cacheStore.read(
      _searchKey(query, page),
      decode: BookSearchPageDto.fromJson,
    );
  }

  /// Arama sonuç sayfasını sorgu ve sayfa numarasıyla anahtarlayarak saklar.
  Future<void> writeSearchPage(
    String query,
    int page,
    BookSearchPageDto searchPage,
  ) {
    return _cacheStore.write(
      _searchKey(query, page),
      searchPage,
      encode: (value) => value.toJson(),
    );
  }

  /// Bir subject için saklanmış kitap listesini okur.
  ///
  /// Cache kaydı bulunamaz veya çözümlenemezse `null` döndürür.
  CachedJsonEntry<List<SubjectBookDto>>? readSubjectBooks(String subjectKey) {
    return _cacheStore.read(
      _subjectKey(subjectKey),
      decode: (json) => (json['books'] as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(SubjectBookDto.fromJson)
          .toList(),
    );
  }

  /// Subject kitaplarını Hive cache'e ve kayıt zamanıyla birlikte yazar.
  Future<void> writeSubjectBooks(
    String subjectKey,
    List<SubjectBookDto> books,
  ) {
    return _cacheStore.write(
      _subjectKey(subjectKey),
      books,
      encode: (items) => {'books': items.map(_subjectToJson).toList()},
    );
  }

  /// Arama sorgusu ve sayfa numarasından cache anahtarı üretir.
  ///
  /// Sorgu küçük harfe çevrilip Base64 URL biçiminde kodlanır.
  String _searchKey(String query, int page) {
    final encodedQuery = base64Url.encode(utf8.encode(query.toLowerCase()));
    return 'explore_search_${encodedQuery}_$page';
  }

  /// Subject cache kaydı için sürümlenmiş anahtar üretir.
  String _subjectKey(String subjectKey) => 'explore_subject_${subjectKey}_v1';

  /// Trend kitap DTO'sunu cache formatında saklanacak JSON'a dönüştürür.
  Map<String, Object?> _trendingToJson(TrendingBookDto book) => {
    'key': book.key,
    'title': book.title,
    'author_name': book.authorNames,
    'author_key': book.authorKeys,
    'cover_i': book.coverId,
    'first_publish_year': book.firstPublishYear,
  };

  /// Subject kitap DTO'sunu cache formatında saklanacak JSON'a dönüştürür.
  Map<String, Object?> _subjectToJson(SubjectBookDto book) => {
    'key': book.key,
    'title': book.title,
    'authors': List.generate(
      book.authorNames.length,
      (index) => {
        'name': book.authorNames[index],
        if (index < book.authorKeys.length)
          'key': '/authors/${book.authorKeys[index]}',
      },
    ),
    'author_keys': book.authorKeys,
    'cover_id': book.coverId,
  };
}
