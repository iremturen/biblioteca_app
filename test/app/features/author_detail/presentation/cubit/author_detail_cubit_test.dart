import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/author_detail/domain/models/author.dart';
import 'package:biblioteca/app/features/author_detail/domain/models/author_reference.dart';
import 'package:biblioteca/app/features/author_detail/domain/models/author_works_page.dart';
import 'package:biblioteca/app/features/author_detail/domain/repositories/author_detail_repository.dart';
import 'package:biblioteca/app/features/author_detail/presentation/cubit/author_detail_cubit.dart';
import 'package:biblioteca/app/features/author_detail/presentation/cubit/author_detail_state.dart';
import 'package:biblioteca/core/errors/failure.dart';
import 'package:biblioteca/core/errors/result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthorDetailRepository extends Mock
    implements AuthorDetailRepository {}

void main() {
  late MockAuthorDetailRepository repository;

  const reference = AuthorReference(authorId: 'OL1A', name: 'Frank Herbert');
  const author = Author(
    authorId: 'OL1A',
    name: 'Frank Herbert',
    bio: 'Novelist',
  );
  const dune = BookSummary(
    workId: 'OL1W',
    title: 'Dune',
    authorNames: ['Frank Herbert'],
  );
  const heretics = BookSummary(
    workId: 'OL2W',
    title: 'Heretics of Dune',
    authorNames: ['Frank Herbert'],
  );

  setUp(() {
    repository = MockAuthorDetailRepository();
    when(
      () => repository.loadAuthor('OL1A'),
    ).thenAnswer((_) async => const Success(author));
    when(() => repository.loadAuthorWorks('OL1A', 0)).thenAnswer(
      (_) async => const Success(
        AuthorWorksPage(books: [dune], nextOffset: 20, hasMore: true),
      ),
    );
    when(() => repository.loadAuthorWorks('OL1A', 20)).thenAnswer(
      (_) async => const Success(
        AuthorWorksPage(
          books: [dune, heretics],
          nextOffset: 40,
          hasMore: false,
        ),
      ),
    );
  });

  blocTest<AuthorDetailCubit, AuthorDetailState>(
    'loads the author and the first works page',
    build: () => AuthorDetailCubit(repository, reference),
    act: (cubit) => cubit.load(),
    expect: () => [
      predicate<AuthorDetailState>(
        (state) =>
            state.status == AuthorDetailStatus.loading && state.isLoadingWorks,
      ),
      predicate<AuthorDetailState>(
        (state) =>
            state.status == AuthorDetailStatus.success &&
            identical(state.author, author),
      ),
      predicate<AuthorDetailState>(
        (state) =>
            !state.isLoadingWorks &&
            state.works.map((book) => book.workId).toList().join() == 'OL1W' &&
            state.nextOffset == 20 &&
            !state.hasReachedEnd,
      ),
    ],
  );

  blocTest<AuthorDetailCubit, AuthorDetailState>(
    'keeps works when the author request fails',
    setUp: () {
      when(
        () => repository.loadAuthor('OL1A'),
      ).thenAnswer((_) async => const Error(NetworkFailure()));
    },
    build: () => AuthorDetailCubit(repository, reference),
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.status, AuthorDetailStatus.failure);
      expect(cubit.state.errorMessage, AppStrings.authErrorNetwork);
      expect(cubit.state.works.single.workId, 'OL1W');
    },
  );

  blocTest<AuthorDetailCubit, AuthorDetailState>(
    'appends the next works page without duplicates',
    build: () => AuthorDetailCubit(repository, reference),
    act: (cubit) async {
      await cubit.load();
      await cubit.loadMoreWorks();
    },
    verify: (cubit) {
      expect(cubit.state.works.map((book) => book.workId), ['OL1W', 'OL2W']);
      expect(cubit.state.hasReachedEnd, isTrue);
      verify(() => repository.loadAuthorWorks('OL1A', 20)).called(1);
    },
  );

  test('toggles the biography expansion', () {
    final cubit = AuthorDetailCubit(repository, reference);

    cubit.toggleBioExpanded();
    expect(cubit.state.isBioExpanded, isTrue);

    cubit.toggleBioExpanded();
    expect(cubit.state.isBioExpanded, isFalse);
  });
}
