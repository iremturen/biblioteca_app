import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/library/domain/models/library_book.dart';
import 'package:biblioteca/app/features/library/presentation/cubit/library_state.dart';
import 'package:biblioteca/app/features/library/presentation/cubit/library_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const summary = BookSummary(
    workId: 'OL1W',
    title: 'Dune',
    authorNames: ['Frank Herbert'],
  );
  const other = BookSummary(
    workId: 'OL2W',
    title: 'Neuromancer',
    authorNames: ['William Gibson'],
  );
  const rated = LibraryBook(
    book: summary,
    shelf: LibraryShelfStatus.finished,
    rating: 5,
  );
  const noted = LibraryBook(
    book: other,
    shelf: LibraryShelfStatus.reading,
    note: 'Later',
  );
  const blankNote = LibraryBook(
    book: other,
    shelf: LibraryShelfStatus.reading,
    note: '   ',
  );

  test('reviewBooks keeps only rated or noted books', () {
    const state = LibraryState(
      status: LibraryLoadStatus.success,
      books: [rated, noted, blankNote],
    );

    expect(state.reviewBooks, [rated, noted]);
  });

  test('profile review view stays empty when no reviewed books exist', () {
    const loading = LibraryState(status: LibraryLoadStatus.loading);
    const failure = LibraryState(status: LibraryLoadStatus.failure);

    expect(
      LibraryCubit.profileReviewsViewFor(loading),
      ProfileReviewsView.empty,
    );
    expect(
      LibraryCubit.profileReviewsViewFor(failure),
      ProfileReviewsView.empty,
    );
  });

  test('profile review view is reviews when rated or noted books exist', () {
    const loading = LibraryState(
      status: LibraryLoadStatus.loading,
      books: [rated],
    );
    const failure = LibraryState(
      status: LibraryLoadStatus.failure,
      books: [rated],
    );

    expect(
      LibraryCubit.profileReviewsViewFor(loading),
      ProfileReviewsView.reviews,
    );
    expect(
      LibraryCubit.profileReviewsViewFor(failure),
      ProfileReviewsView.reviews,
    );
  });

  test('profile review view is empty when no book has a rating or note', () {
    const state = LibraryState(
      status: LibraryLoadStatus.success,
      books: [blankNote],
    );

    expect(LibraryCubit.profileReviewsViewFor(state), ProfileReviewsView.empty);
  });

  test('reviewView is content when reviewed books exist', () {
    const state = LibraryState(
      status: LibraryLoadStatus.success,
      books: [rated],
    );

    expect(
      LibraryCubit.profileReviewsViewFor(state),
      ProfileReviewsView.reviews,
    );
  });
}
