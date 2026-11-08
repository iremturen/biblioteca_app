import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/models/book_review.dart';
import '../../domain/models/book_review_post.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/review_remote_data_source.dart';

/// Kitap değerlendirme verilerini data source katmanından alıp domain sonucuna dönüştürür.
class ReviewRepositoryImpl implements ReviewRepository {
  const ReviewRepositoryImpl(this._remote);

  final ReviewRemoteDataSource _remote;

  @override
  Future<Result<Unit>> saveReview(BookReview review) async {
    try {
      await _remote.saveReview(review);
      return const Success(Unit());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<Unit>> deleteReview(String workId) async {
    try {
      await _remote.deleteReview(workId);
      return const Success(Unit());
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<List<BookReviewPost>>> loadBookReviews(String workId) async {
    try {
      return Success(await _remote.loadBookReviews(workId));
    } catch (error) {
      return Error(_mapError(error));
    }
  }

  @override
  Future<Result<List<BookReviewPost>>> loadReviewFeed() async {
    try {
      return Success(await _remote.loadReviewFeed());
    } catch (error) {
      final failure = _mapError(error);
      return Error(
        failure is UnknownFailure ? UnknownFailure(error.toString()) : failure,
      );
    }
  }

  @override
  Future<Result<List<BookReviewPost>>> loadReviewFeedPage({
    required int offset,
    required int limit,
  }) async {
    try {
      return Success(
        await _remote.loadReviewFeedPage(offset: offset, limit: limit),
      );
    } catch (error) {
      final failure = _mapError(error);
      return Error(
        failure is UnknownFailure ? UnknownFailure(error.toString()) : failure,
      );
    }
  }

  @override
  Future<Result<List<BookReviewPost>>> loadUserReviews(String username) async {
    try {
      return Success(await _remote.loadUserReviews(username));
    } catch (error) {
      final failure = _mapError(error);
      return Error(
        failure is UnknownFailure ? UnknownFailure(error.toString()) : failure,
      );
    }
  }

  @override
  Stream<List<BookReviewPost>> watchReviewFeed() => _remote.watchReviewFeed();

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
