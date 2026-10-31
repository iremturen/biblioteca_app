import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/review/domain/models/book_review.dart';
import 'package:biblioteca/app/features/review/domain/repositories/review_repository.dart';
import 'package:biblioteca/app/features/review/presentation/cubit/review_cubit.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockReviewRepository extends Mock implements ReviewRepository {}

void main() {
  late MockReviewRepository repository;

  setUpAll(() {
    registerFallbackValue(BookReview(workId: 'fallback'));
  });

  setUp(() {
    repository = MockReviewRepository();
    when(
      () => repository.saveReview(any()),
    ).thenAnswer((_) async => const Success(Unit()));
  });

  blocTest<ReviewCubit, ReviewState>(
    'saves a trimmed note',
    build: () => ReviewCubit(repository),
    act: (cubit) async {
      final saved = await cubit.saveNote('OL1W', '  loved it  ');
      expect(saved, isTrue);
    },
    expect: () => [
      predicate<ReviewState>(
        (state) => state.isSaving && state.errorMessage == null,
      ),
      predicate<ReviewState>(
        (state) => !state.isSaving && state.errorMessage == null,
      ),
    ],
    verify: (_) {
      final review =
          verify(() => repository.saveReview(captureAny())).captured.single
              as BookReview;
      expect(review.workId, 'OL1W');
      expect(review.note, 'loved it');
      expect(review.rating, isNull);
    },
  );

  blocTest<ReviewCubit, ReviewState>(
    'shows an error when the rating cannot be saved',
    setUp: () {
      when(
        () => repository.saveReview(any()),
      ).thenAnswer((_) async => const Error(PermissionDeniedFailure()));
    },
    build: () => ReviewCubit(repository),
    act: (cubit) async {
      cubit.selectRating(4);
      final saved = await cubit.saveRating('OL1W', 4);
      expect(saved, isFalse);
    },
    expect: () => [
      predicate<ReviewState>((state) => state.selectedRating == 4),
      predicate<ReviewState>(
        (state) => state.isSaving && state.selectedRating == 4,
      ),
      predicate<ReviewState>(
        (state) =>
            !state.isSaving &&
            state.errorMessage == AppStrings.profilePermissionDenied,
      ),
    ],
  );
}
