import 'dart:async';

import 'package:biblioteca/app/features/review/data/datasources/review_remote_data_source.dart';
import 'package:biblioteca/app/features/review/data/repositories/review_repository_impl.dart';
import 'package:biblioteca/app/features/review/domain/models/book_review.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../support/result_matchers.dart';

class MockReviewRemoteDataSource extends Mock
    implements ReviewRemoteDataSource {}

void main() {
  late MockReviewRemoteDataSource remote;
  late ReviewRepositoryImpl repository;
  final review = BookReview(workId: 'OL1W', rating: 5, note: 'Loved it');

  setUp(() {
    remote = MockReviewRemoteDataSource();
    repository = ReviewRepositoryImpl(remote);
  });

  test('saves a review', () async {
    when(() => remote.saveReview(review)).thenAnswer((_) async {});

    expect(expectSuccess(await repository.saveReview(review)), const Unit());
    verify(() => remote.saveReview(review)).called(1);
  });

  test('maps review write failures', () async {
    when(() => remote.saveReview(review)).thenThrow(TimeoutException('slow'));
    expectFailure(await repository.saveReview(review), isA<NetworkFailure>());

    when(
      () => remote.saveReview(review),
    ).thenThrow(FirebaseAuthException(code: 'no-current-user'));
    expectFailure(
      await repository.saveReview(review),
      isA<UnauthenticatedFailure>(),
    );

    when(() => remote.saveReview(review)).thenThrow(
      FirebaseException(plugin: 'cloud_firestore', code: 'permission-denied'),
    );
    expectFailure(
      await repository.saveReview(review),
      isA<PermissionDeniedFailure>(),
    );

    when(() => remote.saveReview(review)).thenThrow(Exception('broken'));
    expectFailure(await repository.saveReview(review), isA<UnknownFailure>());
  });
}
