import 'package:biblioteca/app/common/domain/models/book_summary.dart';
import 'package:biblioteca/app/features/library/domain/models/library_book.dart';
import 'package:biblioteca/app/features/library/presentation/cubit/library_state.dart';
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

  test('reviewView is loading before any books arrive', () {
    const state = LibraryState(status: LibraryLoadStatus.loading);

    expect(state.reviewView, ReviewListView.loading);
  });

  test('reviewView is failure when loading fails without books', () {
    const state = LibraryState(status: LibraryLoadStatus.failure);

    expect(state.reviewView, ReviewListView.failure);
  });

  test('reviewView keeps showing reviews while loading or failing', () {
    const loading = LibraryState(
      status: LibraryLoadStatus.loading,
      books: [rated],
    );
    const failure = LibraryState(
      status: LibraryLoadStatus.failure,
      books: [rated],
    );

    expect(loading.reviewView, ReviewListView.content);
    expect(failure.reviewView, ReviewListView.content);
  });

  test('reviewView is empty when no book has a rating or note', () {
    const state = LibraryState(
      status: LibraryLoadStatus.success,
      books: [blankNote],
    );

    expect(state.reviewView, ReviewListView.empty);
  });

  test('reviewView is content when reviewed books exist', () {
    const state = LibraryState(
      status: LibraryLoadStatus.success,
      books: [rated],
    );

    expect(state.reviewView, ReviewListView.content);
  });
}
