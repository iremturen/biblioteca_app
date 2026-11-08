import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';
import '../../domain/repositories/library_repository.dart';
import '../datasources/library_remote_data_source.dart';

/// Kitaplık verilerini data source katmanından alıp domain sonucuna dönüştürür.
class LibraryRepositoryImpl implements LibraryRepository {
  const LibraryRepositoryImpl(this._remote);

  final LibraryRemoteDataSource _remote;

  @override
  Future<Result<List<LibraryBook>>> loadBooks() async {
    try {
      final books = await _remote.loadBooks();
      return Success(books.map((book) => book.toEntity()).toList());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<List<LibraryBook>>> loadBooksForUsername(
    String username,
  ) async {
    try {
      final books = await _remote.loadBooksForUsername(username);
      return Success(books.map((book) => book.toEntity()).toList());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<LibraryBook>> saveBook(
    BookSummary book,
    LibraryShelfStatus shelf,
  ) async {
    try {
      return Success((await _remote.saveBook(book, shelf)).toEntity());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<LibraryBook>> updateShelf(
    String workId,
    LibraryShelfStatus shelf,
  ) async {
    try {
      return Success((await _remote.updateShelf(workId, shelf)).toEntity());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<LibraryBook>> updateProgress(
    String workId,
    int currentPage,
    int totalPages,
  ) async {
    try {
      return Success(
        (await _remote
                .updateProgress(workId, currentPage, totalPages)
                .timeout(const Duration(seconds: 15)))
            .toEntity(),
      );
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<Unit>> removeBook(String workId) async {
    try {
      await _remote.removeBook(workId);
      return const Success(Unit());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  Failure _mapError(Object error) {
    if (error is TimeoutException) return const NetworkFailure();
    if (error is FirebaseAuthException) {
      return error.code == 'no-current-user'
          ? const UnauthenticatedFailure()
          : const UnknownFailure();
    }
    if (error is FirebaseException) {
      return switch (error.code) {
        'unavailable' ||
        'network-request-failed' ||
        'deadline-exceeded' ||
        'retry-limit-exceeded' => const NetworkFailure(),
        'permission-denied' => const PermissionDeniedFailure(),
        _ => const UnknownFailure(),
      };
    }
    return const UnknownFailure();
  }
}
