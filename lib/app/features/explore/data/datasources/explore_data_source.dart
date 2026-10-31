import 'package:dio/dio.dart';

import '../../../../../core/services/json_cache_store.dart';
import '../dto/book_search_page_dto.dart';
import '../dto/subject_book_dto.dart';
import '../dto/trending_book_dto.dart';
import '../../domain/constants/explore_search_config.dart';
import 'local/explore_local_data_source.dart';
import 'remote/explore_remote_data_source.dart';

class ExploreDataSource {
  ExploreDataSource(this._remote, this._local);

  final ExploreRemoteDataSource _remote;
  final ExploreLocalDataSource _local;

  /// Devam eden kitap arama API isteğini iptal eder.
  void cancelSearch() => _remote.cancelSearch();

  /// Arama sonuçlarını cache'ten veya Open Library API'sinden getirir.
  ///
  /// Taze cache varsa doğrudan döndürür; sonuç API'den alındıysa cache'e
  /// kaydeder. API başarısız olursa mevcut eski cache'i kullanır.
  ///
  /// Throws:
  /// * [DioException]: İstek iptal edilir veya cache yokken API hatası oluşursa.
  /// * [FormatException]: Yanıt geçersiz ve kullanılabilir cache yoksa.
  Future<BookSearchPageDto> searchBooks(String query, int page) {
    final cached = _local.readSearchPage(query, page);
    return _readThroughCache(
      cached: cached,
      cacheDuration: ExploreLocalDataSource.searchDuration,
      loadRemote: () => _remote.searchBooks(query, page),
      saveToCache: (pageData) => _local.writeSearchPage(query, page, pageData),
    );
  }

  /// Trend kitapları cache süresini ve eski veri dönüşünü gözeterek yükler.
  ///
  /// Taze cache'i kullanır; aksi durumda API'yi çağırıp sonucu cache'e yazar.
  Future<List<TrendingBookDto>> loadTrendingBooks() {
    final cached = _local.readTrendingBooks();
    return _readThroughCache(
      cached: cached,
      cacheDuration: ExploreLocalDataSource.trendingDuration,
      loadRemote: _remote.loadTrendingBooks,
      saveToCache: _local.writeTrendingBooks,
    );
  }

  /// Bir veya daha fazla subject'in kitaplarını birleştirip tekrarları ayıklar.
  ///
  /// Birleştirme kitap anahtarına (`key`) göre yapılır.
  Future<SubjectBooksPageDto> loadCategoryBooks(
    List<String> subjectKeys,
    int offset,
  ) async {
    if (subjectKeys.isEmpty) {
      return SubjectBooksPageDto(
        books: const [],
        nextOffset: offset,
        hasMore: false,
      );
    }

    final uniqueBooks = <String, SubjectBookDto>{};
    final pages = await Future.wait(
      subjectKeys.map((subjectKey) => _loadSubjectBooks(subjectKey, offset)),
    );
    for (final page in pages) {
      for (final book in page.books) {
        if (book.key.isNotEmpty && book.title.isNotEmpty) {
          uniqueBooks.putIfAbsent(book.key, () => book);
        }
      }
    }
    return SubjectBooksPageDto(
      books: uniqueBooks.values.toList(),
      nextOffset: offset + ExploreSearchConfig.subjectPageSize,
      hasMore: pages.any((page) => page.hasMore),
    );
  }

  /// Tek bir subject'in kitaplarını cache'ten veya API'den yükler.
  Future<SubjectBooksPageDto> _loadSubjectBooks(String subjectKey, int offset) {
    final cached = _local.readSubjectBooks(subjectKey, offset);
    return _readThroughCache(
      cached: cached,
      cacheDuration: ExploreLocalDataSource.subjectDuration,
      loadRemote: () => _remote.loadSubjectBooks(subjectKey, offset),
      saveToCache: (page) => _local.writeSubjectBooks(subjectKey, offset, page),
    );
  }

  /// Cache okuma, API'den yenileme, kaydetme ve eski veriye dönme akışını yürütür.
  ///
  /// İptal edilen istekleri eski cache ile maskelemez; iptal hatasını üst
  /// katmana iletir.
  Future<T> _readThroughCache<T>({
    required CachedJsonEntry<T>? cached,
    required Duration cacheDuration,
    required Future<T> Function() loadRemote,
    required Future<void> Function(T value) saveToCache,
  }) async {
    if (cached != null && cached.isFresh(cacheDuration)) return cached.value;

    try {
      final value = await loadRemote();
      await saveToCache(value);
      return value;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel || cached == null) rethrow;
      return cached.value;
    } on FormatException {
      if (cached == null) rethrow;
      return cached.value;
    }
  }
}
