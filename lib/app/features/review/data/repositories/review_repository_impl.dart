import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/models/book_review.dart';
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
