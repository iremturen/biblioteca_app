import 'package:dio/dio.dart';

import '../../../domain/constants/explore_search_config.dart';
import '../../dto/book_search_page_dto.dart';
import '../../dto/subject_book_dto.dart';
import '../../dto/trending_book_dto.dart';

class ExploreRemoteDataSource {
  ExploreRemoteDataSource(this._dio);

  static const _trendingPageSize = 20;
  static const _trendingQuery = 'trending_z_score:{0 TO *]';
  static const _trendingFields =
      'key,title,author_name,author_key,cover_i,first_publish_year';
  static const _searchFields =
      'key,title,author_name,author_key,cover_i,first_publish_year';

  final Dio _dio;
  CancelToken? _searchCancelToken;

  /// Devam eden kitap arama isteğini iptal eder ve token'ı sıfırlar.
  void cancelSearch() {
    final token = _searchCancelToken;
    if (token != null && !token.isCancelled) token.cancel();
    _searchCancelToken = null;
  }

  /// Open Library'den trend olan ilk 20 kitabı getirir.
  ///
  /// `/search.json` endpoint'ini `sort=trending` ile sorgular ve kayıtları
  /// [TrendingBookDto] listesine dönüştürür. `key` veya `title` alanı boş
  /// olan kitaplar sonuçlardan çıkarılır.
  ///
  /// Throws:
  /// * [FormatException]: Yanıttaki `docs` alanı liste değilse.
  /// * [DioException]: Ağ veya HTTP hatası oluşursa.
  Future<List<TrendingBookDto>> loadTrendingBooks() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/search.json',
      queryParameters: {
        'q': _trendingQuery,
        'sort': 'trending',
        'fields': _trendingFields,
        'limit': _trendingPageSize,
      },
    );
    final docs = response.data?['docs'];
    if (docs is! List) throw const FormatException('Invalid books response');

    return docs
        .whereType<Map<String, dynamic>>()
        .map(TrendingBookDto.fromJson)
        .where((book) => book.key.isNotEmpty && book.title.isNotEmpty)
        .toList();
  }

  /// Kitap veya yazar adına göre sayfalı arama yapar.
  ///
  /// `/search.json` endpoint'ine [query] ve [page] değerlerini gönderir.
  /// İstek, [cancelSearch] çağrısıyla iptal edilebilir.
  ///
  /// Throws:
  /// * [FormatException]: Yanıt beklenen `docs` listesini içermiyorsa.
  /// * [DioException]: İstek başarısız olur veya iptal edilirse.
  Future<BookSearchPageDto> searchBooks(String query, int page) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/search.json',
      queryParameters: {
        'q': query,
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
  /// Throws:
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
    return SubjectBooksPageDto.fromJson(
      offset,
      ExploreSearchConfig.subjectPageSize,
      data,
    );
  }
}
