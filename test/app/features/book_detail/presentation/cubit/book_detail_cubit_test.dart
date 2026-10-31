import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/book_detail/domain/models/book_detail.dart';
import 'package:biblioteca/app/features/book_detail/domain/repositories/book_detail_repository.dart';
import 'package:biblioteca/app/features/book_detail/presentation/cubit/book_detail_cubit.dart';
import 'package:biblioteca/app/features/book_detail/presentation/cubit/book_detail_state.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockBookDetailRepository extends Mock implements BookDetailRepository {}

void main() {
  late MockBookDetailRepository repository;

  const summary = BookSummary(
    workId: 'OL1W',
    title: 'Dune',
    authorNames: ['Frank Herbert'],
  );
  const detail = BookDetail(
    workId: 'OL1W',
    title: 'Dune',
    description: 'Sand',
    subjects: ['fiction'],
    authorKeys: ['OL1A'],
  );

  setUp(() {
    repository = MockBookDetailRepository();
  });

  blocTest<BookDetailCubit, BookDetailState>(
    'keeps the summary and shows the loaded detail',
    setUp: () {
      when(
        () => repository.loadBookDetail('OL1W'),
      ).thenAnswer((_) async => const Success(detail));
    },
    build: () => BookDetailCubit(repository),
    act: (cubit) => cubit.load('OL1W', summary: summary),
    expect: () => [
      predicate<BookDetailState>(
        (state) =>
            state.status == BookDetailStatus.loading &&
            identical(state.summary, summary),
      ),
      predicate<BookDetailState>(
        (state) =>
            state.status == BookDetailStatus.success &&
            identical(state.summary, summary) &&
            identical(state.detail, detail) &&
            state.errorMessage == null,
      ),
    ],
  );

  blocTest<BookDetailCubit, BookDetailState>(
    'keeps the summary when the detail fails',
    setUp: () {
      when(
        () => repository.loadBookDetail('OL1W'),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => BookDetailCubit(repository),
    act: (cubit) => cubit.load('OL1W', summary: summary),
    expect: () => [
      predicate<BookDetailState>(
        (state) => state.status == BookDetailStatus.loading,
      ),
      predicate<BookDetailState>(
        (state) =>
            state.status == BookDetailStatus.failure &&
            identical(state.summary, summary) &&
            state.errorMessage == AppStrings.authErrorNetwork,
      ),
    ],
  );
}
