import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';
import '../../domain/repositories/library_repository.dart';
import '../datasources/library_remote_data_source.dart';
import '../datasources/local/library_local_data_source.dart';
import '../dto/library_book_dto.dart';

/// Kitaplık verilerini uzak ve yerel kaynaklardan alıp domain sonucuna dönüştürür.
class LibraryRepositoryImpl implements LibraryRepository {
  const LibraryRepositoryImpl(this._remote, [this._local]);

  final LibraryRemoteDataSource _remote;
  final LibraryLocalDataSource? _local;

  @override
  Future<Result<List<LibraryBook>>> loadBooks() async {
    final userId = _remote.currentUserId;
    final cachedBooks = userId == null ? null : _local?.readBooks(userId);
    try {
      final books = await _remote.loadBooks();
      if (userId != null) await _local?.writeBooks(userId, books);
      return Success(books.map((book) => book.toEntity()).toList());
    } catch (error) {
      final failure = _mapError(error);
      if (cachedBooks != null && failure is NetworkFailure) {
        return Success(cachedBooks.map((book) => book.toEntity()).toList());
      }
      return Error(failure);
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
      final saved = await _remote.saveBook(book, shelf);
      await _replaceCachedBook(saved);
      return Success(saved.toEntity());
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
      final updated = await _remote.updateShelf(workId, shelf);
      await _replaceCachedBook(updated);
      return Success(updated.toEntity());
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
      final updated = await _remote
          .updateProgress(workId, currentPage, totalPages)
          .timeout(const Duration(seconds: 15));
      await _replaceCachedBook(updated);
      return Success(updated.toEntity());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<Unit>> removeBook(String workId) async {
    try {
      await _remote.removeBook(workId);
      final userId = _remote.currentUserId;
      final cached = userId == null ? null : _local?.readBooks(userId);
      if (userId != null && cached != null) {
        await _local?.writeBooks(
          userId,
          cached.where((book) => book.book.workId != workId).toList(),
        );
      }
      return const Success(Unit());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<void> clearCachedBooks(String userId) async {
    await _local?.deleteBooks(userId);
  }

  Future<void> _replaceCachedBook(LibraryBookDto updated) async {
    final userId = _remote.currentUserId;
    final cached = userId == null ? null : _local?.readBooks(userId);
    if (userId == null || cached == null) return;

    final index = cached.indexWhere(
      (book) => book.book.workId == updated.book.workId,
    );
    if (index < 0) {
      cached.insert(0, updated);
    } else {
      cached[index] = updated;
    }
    await _local?.writeBooks(userId, cached);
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
