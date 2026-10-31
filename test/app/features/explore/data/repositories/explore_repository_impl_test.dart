import 'package:biblioteca/app/features/explore/data/datasources/explore_data_source.dart';
import 'package:biblioteca/app/features/explore/data/dto/book_search_page_dto.dart';
import 'package:biblioteca/app/features/explore/data/dto/subject_book_dto.dart';
import 'package:biblioteca/app/features/explore/data/dto/trending_book_dto.dart';
import 'package:biblioteca/app/features/explore/domain/models/trending_period.dart';
import 'package:biblioteca/app/features/explore/data/repositories/explore_repository_impl.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../support/result_matchers.dart';

class MockExploreDataSource extends Mock implements ExploreDataSource {}

void main() {
  late MockExploreDataSource dataSource;
  late ExploreRepositoryImpl repository;

  const trending = TrendingBookDto(
    key: '/works/OL1W',
    title: 'Dune',
    authorNames: ['Frank Herbert'],
    authorKeys: ['OL1A'],
    coverId: 42,
    firstPublishYear: 1965,
  );
  const subjectBook = SubjectBookDto(
    key: '/works/OL2W',
    title: 'Neuromancer',
    authorNames: ['William Gibson'],
    authorKeys: ['OL2A'],
    coverId: 0,
  );

  setUpAll(() {
    registerFallbackValue(<String>[]);
    registerFallbackValue(TrendingPeriod.trend);
  });

  setUp(() {
    dataSource = MockExploreDataSource();
    repository = ExploreRepositoryImpl(dataSource);
  });

  test('maps trending books and skips an empty stale page', () async {
    when(
      () => dataSource.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
    ).thenAnswer((invocation) async {
      final onStale =
          invocation.namedArguments[#onStale]
              as void Function(List<TrendingBookDto>)?;
      onStale?.call(const []);
      onStale?.call(const [trending]);
      return const [trending];
    });
    final staleTitles = <String>[];

    final books = expectSuccess(
      await repository.loadTrendingBooks(
        TrendingPeriod.trend,
        onStale: (page) => staleTitles.addAll(page.map((book) => book.title)),
      ),
    );

    expect(staleTitles, ['Dune']);
    expect(books.single.workId, 'OL1W');
    expect(
      books.single.coverUrl,
      'https://covers.openlibrary.org/b/id/42-M.jpg',
    );
    expect(books.single.firstPublishYear, 1965);
  });

  test('returns a network failure when trending cannot be loaded', () async {
    when(
      () => dataSource.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
    ).thenThrow(Exception('offline'));

    expectFailure(
      await repository.loadTrendingBooks(TrendingPeriod.daily),
      isA<NetworkFailure>(),
    );
    verify(
      () => dataSource.loadTrendingBooks(
        TrendingPeriod.daily,
        onStale: any(named: 'onStale'),
      ),
    ).called(1);
  });

  test(
    'maps a subject page and forwards only a non-empty stale page',
    () async {
      final page = SubjectBooksPageDto(
        books: const [subjectBook],
        nextOffset: 12,
        hasMore: true,
      );
      when(
        () => dataSource.loadCategoryBooks(
          any(),
          any(),
          onStale: any(named: 'onStale'),
        ),
      ).thenAnswer((invocation) async {
        final onStale =
            invocation.namedArguments[#onStale]
                as void Function(SubjectBooksPageDto)?;
        onStale?.call(const SubjectBooksPageDto());
        onStale?.call(page);
        return page;
      });
      final staleCounts = <int>[];

      final result = expectSuccess(
        await repository.loadCategoryBooks(
          const ['fiction'],
          0,
          onStale: (stale) => staleCounts.add(stale.books.length),
        ),
      );

      expect(staleCounts, [1]);
      expect(result.books.single.workId, 'OL2W');
      expect(result.books.single.coverUrl, isNull);
      expect(result.nextOffset, 12);
      expect(result.hasMore, isTrue);
    },
  );

  test('maps search results and cancels the active search', () async {
    when(
      () =>
          dataSource.searchBooks(any(), any(), onStale: any(named: 'onStale')),
    ).thenAnswer(
      (_) async => const BookSearchPageDto(totalCount: 1, books: [trending]),
    );

    final page = expectSuccess(await repository.searchBooks('dune', 1));
    repository.cancelSearch();

    expect(page.totalCount, 1);
    expect(page.books.single.workId, 'OL1W');
    verify(() => dataSource.cancelSearch()).called(1);
  });
}
