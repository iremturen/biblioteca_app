import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/review/domain/models/book_review.dart';
import 'package:biblioteca/app/features/review/domain/models/book_review_post.dart';
import 'package:biblioteca/app/features/review/domain/repositories/review_repository.dart';
import 'package:biblioteca/app/features/review/presentation/cubit/review_cubit.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('rating dialog fits a narrow screen', (tester) async {
    tester.view.physicalSize = const Size(280, 520);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      BlocProvider(
        create: (_) => ReviewCubit(_Repository()),
        child: const MaterialApp(home: _OpenRating()),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.libraryRatingTitle), findsOneWidget);
    expect(find.byIcon(Icons.star_outline_rounded), findsNWidgets(5));
    expect(tester.takeException(), isNull);
  });
}

class _OpenRating extends StatelessWidget {
  const _OpenRating();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TextButton(
        onPressed: () => BookRatingDialog.show(context, bookTitle: 'Dune'),
        child: const Text('open'),
      ),
    );
  }
}

class _Repository implements ReviewRepository {
  @override
  Future<Result<List<BookReviewPost>>> loadReviewFeed() async =>
      const Success(<BookReviewPost>[]);

  @override
  Future<Result<List<BookReviewPost>>> loadUserReviews(String username) async =>
      const Success(<BookReviewPost>[]);

  @override
  Future<Result<List<BookReviewPost>>> loadReviewFeedPage({
    required int offset,
    required int limit,
  }) async => const Success(<BookReviewPost>[]);

  @override
  Stream<List<BookReviewPost>> watchReviewFeed() => const Stream.empty();

  @override
  Future<Result<List<BookReviewPost>>> loadBookReviews(String workId) async =>
      const Success(<BookReviewPost>[]);

  @override
  Future<Result<Unit>> deleteReview(String workId) async =>
      const Success(Unit());

  @override
  Future<Result<Unit>> saveReview(BookReview review) async {
    return const Success(Unit());
  }
}
