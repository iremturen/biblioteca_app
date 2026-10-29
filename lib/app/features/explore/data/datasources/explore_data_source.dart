import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:hive_ce/hive.dart';

import '../dtos/book_search_page_dto.dart';
import '../dtos/subject_book_dto.dart';
import '../dtos/trending_book_dto.dart';
import '../../domain/constants/explore_search_config.dart';

class ExploreDataSource {
  ExploreDataSource(this._dio, this._cacheBox);

  static const _cacheKey = 'explore_trending_books_v1';
  static const _cacheDuration = Duration(hours: 6);
  static const _subjectCacheDuration = Duration(hours: 24);
  static const _searchCacheDuration = Duration(hours: 1);

  final Dio _dio;
  final Box<String> _cacheBox;
  CancelToken? _searchCancelToken;

  void cancelSearch() {
    final token = _searchCancelToken;
    if (token != null && !token.isCancelled) token.cancel();
    _searchCancelToken = null;
  }

  Future<BookSearchPageDto> searchBooks(String query, int page) async {
    final cacheKey = _searchCacheKey(query, page);
    final cached = _readSearchCache(cacheKey);
    if (cached != null &&
        DateTime.now().difference(cached.savedAt) < _searchCacheDuration) {
      return cached.page;
    }

    final cancelToken = _searchCancelToken ??= CancelToken();
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/search.json',
        queryParameters: {
          'q': query,
          'fields':
              'key,title,author_name,author_key,cover_i,first_publish_year',
          'page': page,
          'limit': ExploreSearchConfig.pageSize,
        },
        cancelToken: cancelToken,
      );
      final data = response.data;
      if (data == null || data['docs'] is! List) {
        throw const FormatException('Invalid search response');
      }
      final searchPage = BookSearchPageDto.fromJson(data);
      await _writeSearchCache(cacheKey, searchPage);
      return searchPage;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (cached != null) return cached.page;
      rethrow;
    } on FormatException {
      if (cached != null) return cached.page;
      rethrow;
    }
  }

  Future<List<TrendingBookDto>> loadTrendingBooks() async {
    final cached = _readCache();
    if (cached != null &&
        DateTime.now().difference(cached.savedAt) < _cacheDuration) {
      return cached.books;
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/search.json',
        queryParameters: {
          'q': 'trending_z_score:{0 TO *]',
          'sort': 'trending',
          'fields': 'key,title,author_name,cover_i,first_publish_year',
          'limit': 20,
        },
      );
      final docs = response.data?['docs'];
      if (docs is! List) throw const FormatException('Invalid books response');
      final books = docs
          .whereType<Map<String, dynamic>>()
          .map(TrendingBookDto.fromJson)
          .where((book) => book.key.isNotEmpty && book.title.isNotEmpty)
          .toList();
      await _writeCache(books);
      return books;
    } on DioException {
      if (cached != null) return cached.books;
      rethrow;
    } on FormatException {
      if (cached != null) return cached.books;
      rethrow;
    }
  }

  Future<List<SubjectBookDto>> loadCategoryBooks(
    List<String> subjectKeys,
  ) async {
    final uniqueBooks = <String, SubjectBookDto>{};
    for (final subjectKey in subjectKeys) {
      final books = await _loadSubject(subjectKey);
      for (final book in books) {
        if (book.key.isNotEmpty && book.title.isNotEmpty) {
          uniqueBooks.putIfAbsent(book.key, () => book);
        }
      }
    }
    return uniqueBooks.values.toList();
  }

  String _searchCacheKey(String query, int page) {
    final encodedQuery = base64Url.encode(utf8.encode(query.toLowerCase()));
    return 'explore_search_${encodedQuery}_$page';
  }

  _SearchCache? _readSearchCache(String cacheKey) {
    final value = _cacheBox.get(cacheKey);
    if (value == null) return null;
    try {
      final json = jsonDecode(value) as Map<String, dynamic>;
      final savedAt = DateTime.tryParse(json['savedAt'] as String? ?? '');
      final page = BookSearchPageDto.fromJson(json);
      if (savedAt == null) return null;
      return _SearchCache(savedAt, page);
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeSearchCache(
    String cacheKey,
    BookSearchPageDto page,
  ) async {
    await _cacheBox.put(
      cacheKey,
      jsonEncode({
        'savedAt': DateTime.now().toIso8601String(),
        ...page.toJson(),
      }),
    );
  }

  Future<List<SubjectBookDto>> _loadSubject(String subjectKey) async {
    final cacheKey = 'explore_subject_${subjectKey}_v1';
    final cached = _readSubjectCache(cacheKey);
    if (cached != null &&
        DateTime.now().difference(cached.savedAt) < _subjectCacheDuration) {
      return cached.books;
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/subjects/$subjectKey.json',
        queryParameters: {'limit': 12},
      );
      final works = response.data?['works'];
      if (works is! List) {
        throw const FormatException('Invalid subject response');
      }
      final books = works
          .whereType<Map<String, dynamic>>()
          .map(SubjectBookDto.fromJson)
          .toList();
      await _writeSubjectCache(cacheKey, books);
      return books;
    } on DioException {
      if (cached != null) return cached.books;
      rethrow;
    } on FormatException {
      if (cached != null) return cached.books;
      rethrow;
    }
  }

  _SubjectCache? _readSubjectCache(String cacheKey) {
    final value = _cacheBox.get(cacheKey);
    if (value == null) return null;
    try {
      final json = jsonDecode(value) as Map<String, dynamic>;
      final savedAt = DateTime.tryParse(json['savedAt'] as String? ?? '');
      final items = json['books'] as List<dynamic>?;
      if (savedAt == null || items == null) return null;
      return _SubjectCache(
        savedAt,
        items
            .whereType<Map<String, dynamic>>()
            .map(SubjectBookDto.fromJson)
            .toList(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeSubjectCache(
    String cacheKey,
    List<SubjectBookDto> books,
  ) async {
    await _cacheBox.put(
      cacheKey,
      jsonEncode({
        'savedAt': DateTime.now().toIso8601String(),
        'books': books
            .map(
              (book) => {
                'key': book.key,
                'title': book.title,
                'authors': book.authorNames
                    .map((name) => {'name': name})
                    .toList(),
                'cover_id': book.coverId,
              },
            )
            .toList(),
      }),
    );
  }

  _TrendingCache? _readCache() {
    final value = _cacheBox.get(_cacheKey);
    if (value == null) return null;
    try {
      final json = jsonDecode(value) as Map<String, dynamic>;
      final savedAt = DateTime.tryParse(json['savedAt'] as String? ?? '');
      final items = json['books'] as List<dynamic>?;
      if (savedAt == null || items == null) return null;
      return _TrendingCache(
        savedAt,
        items
            .whereType<Map<String, dynamic>>()
            .map(TrendingBookDto.fromJson)
            .toList(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeCache(List<TrendingBookDto> books) async {
    await _cacheBox.put(
      _cacheKey,
      jsonEncode({
        'savedAt': DateTime.now().toIso8601String(),
        'books': books
            .map(
              (book) => {
                'key': book.key,
                'title': book.title,
                'author_name': book.authorNames,
                'cover_i': book.coverId,
                'first_publish_year': book.firstPublishYear,
              },
            )
            .toList(),
      }),
    );
  }
}

class _TrendingCache {
  const _TrendingCache(this.savedAt, this.books);

  final DateTime savedAt;
  final List<TrendingBookDto> books;
}

class _SubjectCache {
  const _SubjectCache(this.savedAt, this.books);

  final DateTime savedAt;
  final List<SubjectBookDto> books;
}

class _SearchCache {
  const _SearchCache(this.savedAt, this.page);

  final DateTime savedAt;
  final BookSearchPageDto page;
}
