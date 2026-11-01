import 'package:dio/dio.dart';

import '../../../domain/constants/explore_search_config.dart';
import '../../../domain/models/trending_period.dart';
import '../../dto/book_search_page_dto.dart';
import '../../dto/subject_book_dto.dart';
import '../../dto/trending_book_dto.dart';

/// Keşif verilerini uzak servisten alır.
class ExploreRemoteDataSource {
  ExploreRemoteDataSource(this._dio);

  static const _trendingPageSize = 20;
  static const _trendingQuery = 'trending_z_score:{0 TO *]';
  static const _trendingSort = 'trending';
  static const _searchFields =
      'key,title,author_name,author_key,cover_i,first_publish_year';
  static const _searchLanguage = 'tr';

  final Dio _dio;
  CancelToken? _searchCancelToken;

  /// Devam eden kitap arama isteğini iptal eder ve token'ı sıfırlar.
  void cancelSearch() {
    final token = _searchCancelToken;
    if (token != null && !token.isCancelled) token.cancel();
    _searchCancelToken = null;
  }

  /// Seçilen dönemin ilk 20 kitabını getirir.
  ///
  /// [TrendingPeriod.trend] son 24 saatte yükselen kitapları `trending_z_score`
  /// sırasında okur. Günlük, aylık ve yıllık listeler `/trending/{period}.json`
  /// üzerinden gelir. `key` veya `title` alanı boş olan kitaplar çıkarılır.
  ///
  /// Olası hatalar:
  /// * [FormatException]: Beklenen kitap listesi yoksa.
  /// * [DioException]: Ağ veya HTTP hatası oluşursa.
  Future<List<TrendingBookDto>> loadTrendingBooks(TrendingPeriod period) async {
    final response = switch (period) {
      TrendingPeriod.trend => await _dio.get<Map<String, dynamic>>(
        '/search.json',
        queryParameters: {
          'q': _trendingQuery,
          'sort': _trendingSort,
          'fields': _searchFields,
          'limit': _trendingPageSize,
        },
      ),
      TrendingPeriod.daily ||
      TrendingPeriod.monthly ||
      TrendingPeriod.yearly => await _dio.get<Map<String, dynamic>>(
        '/trending/${period.name}.json',
        queryParameters: {'limit': _trendingPageSize},
      ),
    };
    final docs =
        response.data?[period == TrendingPeriod.trend ? 'docs' : 'works'];
    return _trendingBooks(docs);
  }

  List<TrendingBookDto> _trendingBooks(Object? raw) {
    if (raw is! List) throw const FormatException('Invalid books response');
    return raw
        .whereType<Map<String, dynamic>>()
        .map(TrendingBookDto.fromJson)
        .where((book) => book.key.isNotEmpty && book.title.isNotEmpty)
        .toList();
  }

  /// Kitap veya yazar adına göre sayfalı arama yapar.
  ///
  /// `/search.json` endpoint'ine [query] ve [page] değerlerini gönderir.
  /// `lang=tr` Türkçe baskıyı öne alır, Türkçe olmayan kitapları elemez.
  /// İstek, [cancelSearch] çağrısıyla iptal edilebilir.
  ///
  /// Olası hatalar:
  /// * [FormatException]: Yanıt beklenen `docs` listesini içermiyorsa.
  /// * [DioException]: İstek başarısız olur veya iptal edilirse.
  Future<BookSearchPageDto> searchBooks(String query, int page) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/search.json',
      queryParameters: {
        'q': query,
        'lang': _searchLanguage,
        'fields': _searchFields,
        'page': page,
        'limit': ExploreSearchConfig.pageSize,
      },
      cancelToken: _searchCancelToken ??= CancelToken(),
    );
    final data = response.data;
    if (data == null || data['docs'] is! List) {
      throw const FormatException('Invalid search response');
    }
    return BookSearchPageDto.fromJson(data);
  }

  /// Verilen Open Library subject anahtarına ait kitapları getirir.
  ///
  /// `/subjects/{subjectKey}.json` endpoint'ini sorgular ve `works` alanını
  /// [SubjectBookDto] listesine dönüştürür.
  ///
  /// Olası hatalar:
  /// * [FormatException]: Yanıttaki `works` alanı liste değilse.
  /// * [DioException]: Ağ veya HTTP hatası oluşursa.
  Future<SubjectBooksPageDto> loadSubjectBooks(
    String subjectKey,
    int offset,
  ) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/subjects/$subjectKey.json',
      queryParameters: {
        'limit': ExploreSearchConfig.subjectPageSize,
        'offset': offset,
      },
    );
    final data = response.data;
    if (data == null || data['works'] is! List) {
      throw const FormatException('Invalid subject response');
    }
    return SubjectBooksPageDto.fromResponse(
      offset,
      ExploreSearchConfig.subjectPageSize,
      data,
    );
  }
}
