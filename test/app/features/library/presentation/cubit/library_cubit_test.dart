import 'dart:async';

import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/library/domain/models/library_book.dart';
import 'package:biblioteca/app/features/library/domain/repositories/library_repository.dart';
import 'package:biblioteca/app/features/library/presentation/cubit/library_cubit.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockLibraryRepository extends Mock implements LibraryRepository {}

void main() {
  late MockLibraryRepository repository;

  const summary = BookSummary(
    workId: 'OL1W',
    title: 'Dune',
    authorNames: ['Frank Herbert'],
  );
  const other = BookSummary(
    workId: 'OL2W',
    title: 'Neuromancer',
    authorNames: ['William Gibson'],
  );
  const reading = LibraryBook(
    book: summary,
    shelf: LibraryShelfStatus.reading,
    currentPage: 1,
    totalPages: 10,
  );
  const finished = LibraryBook(book: other, shelf: LibraryShelfStatus.finished);

  Matcher shelfState({
    LibraryLoadStatus? status,
    List<String>? workIds,
    LibraryShelfStatus? shelf,
    bool? isMutating,
    String? errorMessage,
    bool? errorCleared,
    LibraryFilter? filter,
    String? searchQuery,
    int? filteredCount,
  }) {
    return predicate<LibraryState>((state) {
      if (status != null && state.status != status) return false;
      final ids = state.books.map((book) => book.book.workId).toList();
      if (workIds != null &&
          (ids.length != workIds.length ||
              ids.indexed.any((item) => item.$2 != workIds[item.$1]))) {
        return false;
      }
      if (shelf != null &&
          (state.books.isEmpty || state.books.first.shelf != shelf)) {
        return false;
      }
      if (isMutating != null && state.isMutating != isMutating) return false;
      if (errorMessage != null && state.errorMessage != errorMessage) {
        return false;
      }
      if (errorCleared == true && state.errorMessage != null) return false;
      if (filter != null && state.filter != filter) return false;
      if (searchQuery != null && state.searchQuery != searchQuery) return false;
      if (filteredCount != null &&
          state.filteredBooks.length != filteredCount) {
        return false;
      }
      return true;
    }, 'library state');
  }

  setUp(() {
    repository = MockLibraryRepository();
    when(
      () => repository.loadBooks(),
    ).thenAnswer((_) async => const Success([reading]));
    when(
      () => repository.saveBook(any(), any()),
    ).thenAnswer((_) async => const Success(reading));
    when(
      () => repository.updateShelf(any(), any()),
    ).thenAnswer((_) async => const Success(finished));
    when(
      () => repository.updateProgress(any(), any(), any()),
    ).thenAnswer((_) async => const Success(reading));
    when(
      () => repository.removeBook(any()),
    ).thenAnswer((_) async => const Success(Unit()));
  });

  setUpAll(() {
    registerFallbackValue(summary);
    registerFallbackValue(LibraryShelfStatus.wantToRead);
  });

  blocTest<LibraryCubit, LibraryState>(
    'loads books and an empty shelf',
    build: () => LibraryCubit(repository),
    act: (cubit) => cubit.load(),
    expect: () => [
      shelfState(status: LibraryLoadStatus.loading, errorCleared: true),
      shelfState(
        status: LibraryLoadStatus.success,
        workIds: const ['OL1W'],
        errorCleared: true,
      ),
    ],
  );

  blocTest<LibraryCubit, LibraryState>(
    'shows an empty shelf',
    setUp: () {
      when(
        () => repository.loadBooks(),
      ).thenAnswer((_) async => const Success([]));
    },
    build: () => LibraryCubit(repository),
    act: (cubit) => cubit.load(),
    expect: () => [
      shelfState(status: LibraryLoadStatus.loading),
      shelfState(status: LibraryLoadStatus.empty, workIds: const []),
    ],
  );

  blocTest<LibraryCubit, LibraryState>(
    'shows a load failure',
    setUp: () {
      when(
        () => repository.loadBooks(),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => LibraryCubit(repository),
    act: (cubit) => cubit.load(),
    expect: () => [
      shelfState(status: LibraryLoadStatus.loading),
      shelfState(
        status: LibraryLoadStatus.failure,
        errorMessage: AppStrings.authErrorNetwork,
      ),
    ],
  );

  blocTest<LibraryCubit, LibraryState>(
    'filters and searches the loaded shelf',
    build: () => LibraryCubit(repository),
    seed: () => const LibraryState(
      status: LibraryLoadStatus.success,
      books: [reading, finished],
    ),
    act: (cubit) {
      cubit.selectFilter(LibraryFilter.finished);
      cubit.selectFilter(LibraryFilter.finished);
      cubit.onSearchChanged('neuro');
    },
    expect: () => [
      shelfState(filter: LibraryFilter.finished, filteredCount: 1),
      shelfState(
        filter: LibraryFilter.finished,
        searchQuery: 'neuro',
        filteredCount: 1,
      ),
    ],
  );

  blocTest<LibraryCubit, LibraryState>(
    'moves a saved book to the front of the shelf',
    build: () => LibraryCubit(repository),
    seed: () =>
        const LibraryState(status: LibraryLoadStatus.success, books: [reading]),
    setUp: () {
      when(
        () => repository.saveBook(other, LibraryShelfStatus.wantToRead),
      ).thenAnswer(
        (_) async => const Success(
          LibraryBook(book: other, shelf: LibraryShelfStatus.wantToRead),
        ),
      );
    },
    act: (cubit) => cubit.saveBook(other, LibraryShelfStatus.wantToRead),
    expect: () => [
      shelfState(isMutating: true, workIds: const ['OL1W']),
      shelfState(
        status: LibraryLoadStatus.success,
        workIds: const ['OL2W', 'OL1W'],
        shelf: LibraryShelfStatus.wantToRead,
        isMutating: false,
      ),
    ],
  );

  blocTest<LibraryCubit, LibraryState>(
    'removes the last book and shows the empty shelf',
    build: () => LibraryCubit(repository),
    seed: () =>
        const LibraryState(status: LibraryLoadStatus.success, books: [reading]),
    act: (cubit) => cubit.removeBook('OL1W'),
    expect: () => [
      shelfState(isMutating: true, workIds: const ['OL1W']),
      shelfState(
        status: LibraryLoadStatus.empty,
        workIds: const [],
        isMutating: false,
      ),
    ],
  );

  blocTest<LibraryCubit, LibraryState>(
    'rolls progress back when the update fails',
    build: () => LibraryCubit(repository),
    seed: () =>
        const LibraryState(status: LibraryLoadStatus.success, books: [reading]),
    setUp: () {
      when(
        () => repository.updateProgress('OL1W', 10, 10),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    act: (cubit) async {
      final saved = await cubit.updateProgress('OL1W', 10, 10);
      expect(saved, isFalse);
    },
    expect: () => [
      predicate<LibraryState>(
        (state) =>
            state.isMutating &&
            state.books.single.shelf == LibraryShelfStatus.finished &&
            state.books.single.currentPage == 10,
      ),
      predicate<LibraryState>(
        (state) =>
            !state.isMutating &&
            state.books.single.shelf == LibraryShelfStatus.reading &&
            state.books.single.currentPage == 1 &&
            state.errorMessage == AppStrings.authErrorNetwork,
      ),
    ],
  );

  test('replaces the shelf when another account signs in', () async {
    final users = StreamController<String?>();
    when(
      () => repository.loadBooks(),
    ).thenAnswer((_) async => const Success([reading]));
    final cubit = LibraryCubit(repository, userIds: users.stream);
    addTearDown(() async {
      await cubit.close();
      await users.close();
    });

    users.add('user-a');
    await cubit.stream.firstWhere((state) => state.books.isNotEmpty);
    expect(cubit.state.books.single.book.workId, 'OL1W');

    when(
      () => repository.loadBooks(),
    ).thenAnswer((_) async => const Success([finished]));
    users.add('user-b');
    await cubit.stream.firstWhere(
      (state) => state.books.any((book) => book.book.workId == 'OL2W'),
    );
    expect(cubit.state.books, [finished]);

    users.add(null);
    await cubit.stream.firstWhere((state) => state.books.isEmpty);
    expect(cubit.state.status, LibraryLoadStatus.initial);
    verify(() => repository.loadBooks()).called(2);
  });

  test('rejects progress that is outside the book', () {
    final cubit = LibraryCubit(repository);
    cubit.beginProgressEdit(currentPage: 1, totalPages: 10);

    cubit.updateProgressCurrentPageInput('11');
    expect(cubit.validateProgressInput(), isNull);
    expect(cubit.state.progressInputError, AppStrings.libraryProgressInvalid);

    cubit.updateProgressCurrentPageInput('4');
    expect(cubit.validateProgressInput(), (4, 10));
    expect(cubit.state.progressInputError, isNull);
  });

  blocTest<LibraryCubit, LibraryState>(
    'stores a trimmed note and clears a blank one',
    build: () => LibraryCubit(repository),
    seed: () =>
        const LibraryState(status: LibraryLoadStatus.success, books: [reading]),
    act: (cubit) {
      cubit.applySavedNote(saved: true, workId: 'OL1W', note: '  Great read  ');
      cubit.applySavedNote(saved: true, workId: 'OL1W', note: '   ');
    },
    expect: () => [
      isA<LibraryState>().having(
        (state) => state.books.single.note,
        'note',
        'Great read',
      ),
      isA<LibraryState>().having(
        (state) => state.books.single.note,
        'note',
        isNull,
      ),
    ],
  );
}
