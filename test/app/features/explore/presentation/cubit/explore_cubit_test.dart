import 'dart:async';

import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/explore/domain/constants/explore_search_config.dart';
import 'package:biblioteca/app/features/explore/domain/models/book_search_page.dart';
import 'package:biblioteca/app/features/explore/domain/models/subject_books_page.dart';
import 'package:biblioteca/app/features/explore/domain/models/trending_period.dart';
import 'package:biblioteca/app/features/explore/domain/repositories/explore_repository.dart';
import 'package:biblioteca/app/features/explore/presentation/cubit/explore_cubit.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExploreRepository extends Mock implements ExploreRepository {}

void main() {
  late MockExploreRepository repository;

  const book = BookSummary(
    workId: 'OL1W',
    title: 'Dune',
    authorNames: ['Frank Herbert'],
  );
  const other = BookSummary(
    workId: 'OL2W',
    title: 'Neuromancer',
    authorNames: ['William Gibson'],
  );

  setUpAll(() {
    registerFallbackValue(<String>[]);
    registerFallbackValue(TrendingPeriod.trend);
  });

  setUp(() {
    repository = MockExploreRepository();
    when(
      () => repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
    ).thenAnswer((_) async => const Success([book]));
    when(() => repository.cancelSearch()).thenReturn(null);
    when(
      () =>
          repository.searchBooks(any(), any(), onStale: any(named: 'onStale')),
    ).thenAnswer(
      (_) async => const Success(BookSearchPage(totalCount: 1, books: [book])),
    );
    when(
      () => repository.loadCategoryBooks(
        any(),
        any(),
        onStale: any(named: 'onStale'),
      ),
    ).thenAnswer(
      (_) async => const Success(
        SubjectBooksPage(books: [book], nextOffset: 12, hasMore: false),
      ),
    );
  });

  blocTest<ExploreCubit, ExploreState>(
    'loads trending books',
    build: () => ExploreCubit(repository),
    act: (cubit) => cubit.load(),
    expect: () => [
      const ExploreState(status: ExploreStatus.loading),
      const ExploreState(status: ExploreStatus.success, trendingBooks: [book]),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'shows an empty trending shelf',
    setUp: () {
      when(
        () =>
            repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
      ).thenAnswer((_) async => const Success([]));
    },
    build: () => ExploreCubit(repository),
    act: (cubit) => cubit.load(),
    expect: () => [
      const ExploreState(status: ExploreStatus.loading),
      const ExploreState(status: ExploreStatus.empty),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'keeps stale trending books when the refresh fails',
    setUp: () {
      when(
        () =>
            repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
      ).thenAnswer((invocation) async {
        final onStale =
            invocation.namedArguments[#onStale]
                as void Function(List<BookSummary>)?;
        onStale?.call(const [book]);
        return const Error(NetworkFailure());
      });
    },
    build: () => ExploreCubit(repository),
    act: (cubit) => cubit.load(),
    expect: () => [
      const ExploreState(status: ExploreStatus.loading),
      const ExploreState(status: ExploreStatus.success, trendingBooks: [book]),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'shows a trending failure when nothing was cached',
    setUp: () {
      when(
        () =>
            repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => ExploreCubit(repository),
    act: (cubit) => cubit.load(),
    expect: () => [
      const ExploreState(status: ExploreStatus.loading),
      const ExploreState(
        status: ExploreStatus.failure,
        errorMessage: AppStrings.authErrorNetwork,
      ),
    ],
  );

  test('does not start a second trending load while one is running', () async {
    final gate = Completer<Result<List<BookSummary>>>();
    when(
      () => repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
    ).thenAnswer((_) => gate.future);
    final cubit = ExploreCubit(repository);

    final first = cubit.load();
    await cubit.load();
    verify(
      () => repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
    ).called(TrendingPeriod.values.length);

    gate.complete(const Success([]));
    await first;
    await cubit.close();
  });

  blocTest<ExploreCubit, ExploreState>(
    'loads the selected period and changes the shelf',
    setUp: () {
      when(
        () => repository.loadTrendingBooks(
          TrendingPeriod.monthly,
          onStale: any(named: 'onStale'),
        ),
      ).thenAnswer((_) async => const Success([other]));
    },
    build: () => ExploreCubit(repository),
    seed: () => const ExploreState(
      status: ExploreStatus.success,
      trendingBooks: [book],
    ),
    act: (cubit) => cubit.selectTrendingPeriod(TrendingPeriod.monthly),
    expect: () => [
      const ExploreState(
        status: ExploreStatus.loading,
        trendingPeriod: TrendingPeriod.monthly,
      ),
      const ExploreState(
        status: ExploreStatus.success,
        trendingPeriod: TrendingPeriod.monthly,
        trendingBooks: [other],
      ),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'keeps the shelf when the active period is selected again',
    build: () => ExploreCubit(repository),
    seed: () => const ExploreState(
      status: ExploreStatus.success,
      trendingBooks: [book],
    ),
    act: (cubit) => cubit.selectTrendingPeriod(TrendingPeriod.trend),
    expect: () => <ExploreState>[],
    verify: (_) {
      verifyNever(
        () =>
            repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
      );
    },
  );

  test('ignores a trending response after the period changes', () async {
    final daily = Completer<Result<List<BookSummary>>>();
    when(
      () => repository.loadTrendingBooks(
        TrendingPeriod.daily,
        onStale: any(named: 'onStale'),
      ),
    ).thenAnswer((_) => daily.future);
    when(
      () => repository.loadTrendingBooks(
        TrendingPeriod.yearly,
        onStale: any(named: 'onStale'),
      ),
    ).thenAnswer((_) async => const Success([other]));
    final cubit = ExploreCubit(repository);

    final first = cubit.selectTrendingPeriod(TrendingPeriod.daily);
    await cubit.selectTrendingPeriod(TrendingPeriod.yearly);
    daily.complete(const Success([book]));
    await first;

    expect(cubit.state.trendingPeriod, TrendingPeriod.yearly);
    expect(cubit.state.trendingBooks.single.workId, other.workId);
    await cubit.close();
  });

  test(
    'preloads the slowest list first and opens a ready shelf immediately',
    () async {
      final seen = <TrendingPeriod>[];
      when(
        () =>
            repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
      ).thenAnswer((invocation) async {
        seen.add(invocation.positionalArguments.first as TrendingPeriod);
        return const Success([book]);
      });
      final cubit = ExploreCubit(repository);

      await cubit.load();
      clearInteractions(repository);
      await cubit.selectTrendingPeriod(TrendingPeriod.yearly);

      expect(seen, [
        TrendingPeriod.yearly,
        TrendingPeriod.monthly,
        TrendingPeriod.trend,
        TrendingPeriod.daily,
      ]);
      expect(cubit.state.trendingPeriod, TrendingPeriod.yearly);
      expect(cubit.state.status, ExploreStatus.success);
      expect(cubit.state.trendingBooks.single.workId, book.workId);
      verifyNever(
        () =>
            repository.loadTrendingBooks(any(), onStale: any(named: 'onStale')),
      );
      await cubit.close();
    },
  );

  test('keeps the visible shelf when a background list fails', () async {
    when(
      () => repository.loadTrendingBooks(
        TrendingPeriod.yearly,
        onStale: any(named: 'onStale'),
      ),
    ).thenAnswer((_) async => const Error(NetworkFailure()));
    final cubit = ExploreCubit(repository);

    await cubit.load();

    expect(cubit.state.status, ExploreStatus.success);
    expect(cubit.state.trendingPeriod, TrendingPeriod.trend);
    expect(cubit.state.trendingBooks.single.workId, book.workId);
    await cubit.close();
  });

  blocTest<ExploreCubit, ExploreState>(
    'waits until the query is long enough',
    build: () => ExploreCubit(repository),
    act: (cubit) => cubit.onSearchChanged('du'),
    expect: () => [const ExploreState(searchQuery: 'du', searchHasText: true)],
    verify: (_) {
      verifyNever(
        () => repository.searchBooks(
          any(),
          any(),
          onStale: any(named: 'onStale'),
        ),
      );
    },
  );

  blocTest<ExploreCubit, ExploreState>(
    'searches after the debounce and drops duplicate books',
    setUp: () {
      when(
        () => repository.searchBooks(
          'dune',
          ExploreSearchConfig.firstPage,
          onStale: any(named: 'onStale'),
        ),
      ).thenAnswer(
        (_) async =>
            const Success(BookSearchPage(totalCount: 2, books: [book, book])),
      );
    },
    build: () => ExploreCubit(repository),
    act: (cubit) => cubit.onSearchChanged(' dune '),
    wait: ExploreSearchConfig.debounceDuration,
    expect: () => [
      const ExploreState(
        searchQuery: 'dune',
        searchHasText: true,
        searchStatus: ExploreSearchStatus.waiting,
      ),
      const ExploreState(
        searchQuery: 'dune',
        searchHasText: true,
        searchStatus: ExploreSearchStatus.loading,
      ),
      const ExploreState(
        searchQuery: 'dune',
        searchHasText: true,
        searchStatus: ExploreSearchStatus.success,
        searchBooks: [book],
        searchPage: ExploreSearchConfig.firstPage,
        totalSearchResults: 2,
      ),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'clears the search when the query becomes empty',
    build: () => ExploreCubit(repository),
    act: (cubit) {
      cubit.onSearchChanged('du');
      cubit.onSearchChanged('   ');
    },
    expect: () => [
      const ExploreState(searchQuery: 'du', searchHasText: true),
      const ExploreState(),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'loads the next search page and stops at the last page',
    build: () => ExploreCubit(repository),
    seed: () => const ExploreState(
      searchQuery: 'dune',
      searchHasText: true,
      searchStatus: ExploreSearchStatus.success,
      searchBooks: [book],
      searchPage: ExploreSearchConfig.firstPage,
      totalSearchResults: 2,
    ),
    setUp: () {
      when(
        () => repository.searchBooks(any(), 2, onStale: any(named: 'onStale')),
      ).thenAnswer(
        (_) async =>
            const Success(BookSearchPage(totalCount: 2, books: [other])),
      );
    },
    act: (cubit) => cubit.loadNextSearchPage(),
    expect: () => [
      const ExploreState(
        searchQuery: 'dune',
        searchHasText: true,
        searchStatus: ExploreSearchStatus.success,
        searchBooks: [book],
        searchPage: ExploreSearchConfig.firstPage,
        totalSearchResults: 2,
        isLoadingMore: true,
      ),
      const ExploreState(
        searchQuery: 'dune',
        searchHasText: true,
        searchStatus: ExploreSearchStatus.success,
        searchBooks: [book, other],
        searchPage: 2,
        totalSearchResults: 2,
        hasReachedSearchEnd: true,
      ),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'loads category books and the following page',
    build: () => ExploreCubit(repository),
    setUp: () {
      when(
        () => repository.loadCategoryBooks(
          any(),
          0,
          onStale: any(named: 'onStale'),
        ),
      ).thenAnswer(
        (_) async => const Success(
          SubjectBooksPage(books: [book, book], nextOffset: 12, hasMore: true),
        ),
      );
      when(
        () => repository.loadCategoryBooks(
          any(),
          12,
          onStale: any(named: 'onStale'),
        ),
      ).thenAnswer(
        (_) async => const Success(
          SubjectBooksPage(books: [other], nextOffset: 24, hasMore: false),
        ),
      );
    },
    act: (cubit) async {
      await cubit.loadCategoryBooks(const ['fiction']);
      await cubit.loadNextCategoryBooks(const ['fiction']);
    },
    expect: () => [
      const ExploreState(
        categoryBooksStatus: ExploreCategoryBooksStatus.loading,
      ),
      const ExploreState(
        categoryBooksStatus: ExploreCategoryBooksStatus.success,
        categoryBooks: [book],
        categoryNextOffset: 12,
      ),
      const ExploreState(
        categoryBooksStatus: ExploreCategoryBooksStatus.success,
        categoryBooks: [book],
        categoryNextOffset: 12,
        isLoadingMoreCategoryBooks: true,
      ),
      const ExploreState(
        categoryBooksStatus: ExploreCategoryBooksStatus.success,
        categoryBooks: [book, other],
        categoryNextOffset: 24,
        hasReachedCategoryBooksEnd: true,
      ),
    ],
  );

  test('cancels the search when the cubit closes', () async {
    final cubit = ExploreCubit(repository);

    await cubit.close();

    verify(() => repository.cancelSearch()).called(1);
  });
}
