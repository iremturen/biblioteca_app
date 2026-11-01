import 'dart:convert';

import '../../../../../../core/services/json_cache_store.dart';
import '../../../domain/models/trending_period.dart';
import '../../dto/book_search_page_dto.dart';
import '../../dto/subject_book_dto.dart';
import '../../dto/trending_book_dto.dart';

/// Keşif verilerini yerel önbellekten okur ve yazar.
class ExploreLocalDataSource {
  ExploreLocalDataSource(this._cacheStore);

  static const trendingDuration = Duration(hours: 24);
  static const subjectDuration = Duration(hours: 24);
  static const searchDuration = Duration(hours: 1);

  final JsonCacheStore _cacheStore;

  /// Cache'teki trend kitapları kayıt zamanıyla birlikte okur.
  ///
  /// Kayıt bulunamaz veya okunamazsa `null`, varsa kayıt zamanı ve
  /// [TrendingBookDto] listesini içeren bir [CachedJsonEntry] döndürür.
  CachedJsonEntry<List<TrendingBookDto>>? readTrendingBooks(
    TrendingPeriod period,
  ) {
    return _cacheStore.read(
      _trendingKey(period),
      decode: (json) => (json['books'] as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(TrendingBookDto.fromJson)
          .toList(),
    );
  }

  /// Trend kitaplarını seçilen dönem için cache JSON biçiminde Hive'a yazar.
  ///
  /// Kayıt zamanı da [JsonCacheStore] tarafından eklenir.
  Future<void> writeTrendingBooks(
    TrendingPeriod period,
    List<TrendingBookDto> books,
  ) {
    return _cacheStore.write(
      _trendingKey(period),
      books,
      encode: (items) => {'books': items.map((book) => book.toJson()).toList()},
    );
  }

  String _trendingKey(TrendingPeriod period) =>
      'explore_trending_${period.name}_v1';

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
  CachedJsonEntry<SubjectBooksPageDto>? readSubjectBooks(
    String subjectKey,
    int offset,
  ) {
    return _cacheStore.read(
      _subjectKey(subjectKey, offset),
      decode: SubjectBooksPageDto.fromJson,
    );
  }

  /// Subject kitaplarını Hive cache'e ve kayıt zamanıyla birlikte yazar.
  Future<void> writeSubjectBooks(
    String subjectKey,
    int offset,
    SubjectBooksPageDto page,
  ) {
    return _cacheStore.write(
      _subjectKey(subjectKey, offset),
      page,
      encode: (value) => value.toJson(),
    );
  }

  /// Arama sorgusu ve sayfa numarasından cache anahtarı üretir.
  ///
  /// Sorgu küçük harfe çevrilip Base64 URL biçiminde kodlanır.
  String _searchKey(String query, int page) {
    final encodedQuery = base64Url.encode(utf8.encode(query.toLowerCase()));
    return 'explore_search_${encodedQuery}_${page}_v2';
  }

  /// Subject cache kaydı için sürümlenmiş anahtar üretir.
  String _subjectKey(String subjectKey, int offset) =>
      'explore_subject_${subjectKey}_${offset}_v2';
}
