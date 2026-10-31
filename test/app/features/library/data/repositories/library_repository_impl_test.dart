import 'dart:async';

import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/library/data/datasources/library_remote_data_source.dart';
import 'package:biblioteca/app/features/library/data/dto/library_book_dto.dart';
import 'package:biblioteca/app/features/library/data/repositories/library_repository_impl.dart';
import 'package:biblioteca/app/features/library/domain/models/library_book.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../support/result_matchers.dart';

class MockLibraryRemoteDataSource extends Mock
    implements LibraryRemoteDataSource {}

void main() {
  late MockLibraryRemoteDataSource remote;
  late LibraryRepositoryImpl repository;

  const book = BookSummary(
    workId: 'OL1W',
    title: 'Dune',
    authorNames: ['Frank Herbert'],
  );

  LibraryBookDto dto({LibraryShelfStatus shelf = LibraryShelfStatus.reading}) {
    return LibraryBookDto.fromValues(
      book: book,
      shelf: shelf,
      progressPercent: 10,
      currentPage: 20,
      totalPages: 200,
    );
  }

  setUp(() {
    remote = MockLibraryRemoteDataSource();
    repository = LibraryRepositoryImpl(remote);
  });

  test('maps loaded books to entities', () async {
    when(() => remote.loadBooks()).thenAnswer((_) async => [dto()]);

    final books = expectSuccess(await repository.loadBooks());

    expect(books.single.book.workId, 'OL1W');
    expect(books.single.shelf, LibraryShelfStatus.reading);
    expect(books.single.currentPage, 20);
  });

  test('maps Firestore and auth failures', () async {
    Future<void> expectLoadFailure(Object error, Matcher failure) async {
      when(() => remote.loadBooks()).thenThrow(error);
      expectFailure(await repository.loadBooks(), failure);
    }

    await expectLoadFailure(
      FirebaseException(plugin: 'cloud_firestore', code: 'permission-denied'),
      isA<PermissionDeniedFailure>(),
    );
    await expectLoadFailure(
      FirebaseException(plugin: 'cloud_firestore', code: 'unavailable'),
      isA<NetworkFailure>(),
    );
    await expectLoadFailure(
      FirebaseAuthException(code: 'no-current-user'),
      isA<UnauthenticatedFailure>(),
    );
    await expectLoadFailure(
      FirebaseAuthException(code: 'other'),
      isA<UnknownFailure>(),
    );
    await expectLoadFailure(TimeoutException('slow'), isA<NetworkFailure>());
    await expectLoadFailure(Exception('broken'), isA<UnknownFailure>());
  });

  test('saves, updates, and removes a book', () async {
    when(
      () => remote.saveBook(book, LibraryShelfStatus.wantToRead),
    ).thenAnswer((_) async => dto(shelf: LibraryShelfStatus.wantToRead));
    when(
      () => remote.updateShelf('OL1W', LibraryShelfStatus.finished),
    ).thenAnswer((_) async => dto(shelf: LibraryShelfStatus.finished));
    when(
      () => remote.updateProgress('OL1W', 40, 200),
    ).thenAnswer((_) async => dto());
    when(() => remote.removeBook('OL1W')).thenAnswer((_) async {});

    final saved = expectSuccess(
      await repository.saveBook(book, LibraryShelfStatus.wantToRead),
    );
    final updated = expectSuccess(
      await repository.updateShelf('OL1W', LibraryShelfStatus.finished),
    );
    final progressed = expectSuccess(
      await repository.updateProgress('OL1W', 40, 200),
    );
    final removed = expectSuccess(await repository.removeBook('OL1W'));

    expect(saved.shelf, LibraryShelfStatus.wantToRead);
    expect(updated.shelf, LibraryShelfStatus.finished);
    expect(progressed.book.title, 'Dune');
    expect(removed, const Unit());
  });

  test('maps a progress timeout to a network failure', () async {
    when(
      () => remote.updateProgress('OL1W', 1, 10),
    ).thenThrow(TimeoutException('slow'));

    expectFailure(
      await repository.updateProgress('OL1W', 1, 10),
      isA<NetworkFailure>(),
    );
  });
}
