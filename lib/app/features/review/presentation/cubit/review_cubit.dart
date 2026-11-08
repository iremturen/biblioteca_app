import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/book_review.dart';
import '../../domain/models/book_review_post.dart';
import '../../domain/repositories/review_repository.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../library/presentation/cubit/library_state.dart';
import 'review_state.dart';

import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
export 'review_state.dart';

/// Kitap değerlendirme ekranının işlemlerini ve state geçişlerini yönetir.
class ReviewCubit extends Cubit<ReviewState> {
  ReviewCubit(this._repository) : super(const ReviewState()) {
    searchFocusNode.addListener(_onSearchFocusChanged);
  }

  final ReviewRepository _repository;
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  void _onSearchFocusChanged() {
    final hasFocus = searchFocusNode.hasFocus;
    if (state.searchHasFocus == hasFocus) return;
    emit(state.copyWith(searchHasFocus: hasFocus));
  }

  void updateSearchQuery(String query) =>
      emit(state.copyWith(searchQuery: query, searchHasText: query.isNotEmpty));

  void clearSearch() {
    searchController.clear();
    updateSearchQuery('');
  }

  @override
  Future<void> close() {
    searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    searchController.dispose();
    return super.close();
  }

  List<LibraryBook> filterReviewBooks(List<LibraryBook> books, String query) {
    final normalizedQuery = query.trim().toLowerCase();
    return books
        .where(
          (book) =>
              (book.rating != null || book.note?.trim().isNotEmpty == true) &&
              (normalizedQuery.isEmpty ||
                  book.book.title.toLowerCase().contains(normalizedQuery)),
        )
        .toList(growable: false);
  }

  ReviewPageContentView reviewPageContentView({
    required LibraryLoadStatus libraryStatus,
    required List<LibraryBook> libraryBooks,
    required List<LibraryBook> filteredBooks,
  }) => switch ((libraryStatus, libraryBooks.isEmpty, filteredBooks.isEmpty)) {
    (LibraryLoadStatus.loading, true, _) => ReviewPageContentView.loading,
    (LibraryLoadStatus.failure, true, _) => ReviewPageContentView.failure,
    (_, _, true) => ReviewPageContentView.empty,
    _ => ReviewPageContentView.books,
  };

  String reviewEmptyMessage(String query) => query.trim().isEmpty
      ? AppStrings.reviewEmpty
      : AppStrings.reviewSearchEmpty;

  ReviewErrorView reviewErrorView(String? message, List<LibraryBook> books) =>
      message != null && books.isNotEmpty
      ? ReviewErrorView.visible
      : ReviewErrorView.hidden;

  ReviewBookRatingView ratingView(LibraryBook book) => book.rating != null
      ? ReviewBookRatingView.visible
      : ReviewBookRatingView.hidden;

  VoidCallback? ratingDialogConfirmAction(int rating, VoidCallback action) =>
      rating > 0 ? action : null;

  ReviewBookNoteView noteView(LibraryBook book) =>
      book.note?.trim().isNotEmpty == true
      ? ReviewBookNoteView.visible
      : ReviewBookNoteView.hidden;

  String noteMenuLabel(LibraryBook book) =>
      noteView(book) == ReviewBookNoteView.visible
      ? AppStrings.libraryEditNote
      : AppStrings.libraryAddNote;

  List<Widget> ratingMenuItems(
    LibraryBook book,
    bool isBusy,
    VoidCallback onEditRating,
  ) => ratingMenuView(book) == ReviewBookRatingView.visible
      ? [
          LiquidGlassMenuItem(
            label: book.rating == null
                ? AppStrings.libraryRateBook
                : AppStrings.reviewEditRating,
            icon: CupertinoIcons.star,
            onPressed: isBusy ? null : onEditRating,
          ),
        ]
      : const [];

  ReviewBookRatingView ratingMenuView(LibraryBook book) =>
      book.rating != null || book.shelf == LibraryShelfStatus.finished
      ? ReviewBookRatingView.visible
      : ReviewBookRatingView.hidden;

  VoidCallback? menuToggleAction(bool isBusy, MenuController controller) =>
      isBusy
      ? null
      : () => controller.isOpen ? controller.close() : controller.open();

  Future<List<BookReviewPost>> loadBookReviews(String workId) async {
    final result = await _repository.loadBookReviews(workId);
    return switch (result) {
      Success(value: final posts) => posts,
      Error(failure: final failure) => throw Exception(
        failure is UnknownFailure && failure.details != null
            ? failure.details
            : FailureMessage.of(failure),
      ),
    };
  }

  Future<List<BookReviewPost>> loadReviewFeed() async {
    final result = await _repository.loadReviewFeed();
    return switch (result) {
      Success(value: final posts) => posts,
      Error(failure: final failure) => throw Exception(
        failure is UnknownFailure && failure.details != null
            ? failure.details
            : FailureMessage.of(failure),
      ),
    };
  }

  Future<List<BookReviewPost>> loadUserReviews(String username) async {
    final result = await _repository.loadUserReviews(username);
    return switch (result) {
      Success(value: final posts) => posts,
      Error(failure: final failure) => throw Exception(
        failure is UnknownFailure && failure.details != null
            ? failure.details
            : FailureMessage.of(failure),
      ),
    };
  }

  Stream<List<BookReviewPost>> watchReviewFeed() =>
      _repository.watchReviewFeed();

  Future<bool> saveRating(String workId, int rating) =>
      _saveReview(BookReview(workId: workId, rating: rating));

  Future<bool> saveNote(String workId, String note) =>
      _saveReview(BookReview(workId: workId, note: note.trim()));

  Future<ReviewPageActionView> savePageRating(
    String workId,
    int? rating,
  ) async {
    if (rating == null) return ReviewPageActionView.cancelled;
    final saved = await saveRating(workId, rating);
    return saved ? ReviewPageActionView.saved : ReviewPageActionView.failed;
  }

  Future<ReviewPageActionView> savePageNote(String workId, String? note) async {
    if (note == null) return ReviewPageActionView.cancelled;
    final saved = await saveNote(workId, note);
    return saved ? ReviewPageActionView.saved : ReviewPageActionView.failed;
  }

  Future<ReviewPageActionView> deletePageReview(
    String workId,
    bool? confirmed,
  ) async {
    if (confirmed != true) return ReviewPageActionView.cancelled;
    final deleted = await deleteReview(workId);
    return deleted ? ReviewPageActionView.saved : ReviewPageActionView.failed;
  }

  String? normalizedPageNote(String note) {
    final normalized = note.trim();
    return normalized.isEmpty ? null : normalized;
  }

  Future<bool> deleteReview(String workId) async {
    if (isClosed) return false;
    emit(state.copyWith(isSaving: true, errorMessage: null));
    final result = await _repository.deleteReview(workId);
    if (isClosed) return false;
    switch (result) {
      case Success():
        emit(state.copyWith(isSaving: false, errorMessage: null));
        return true;
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
        return false;
    }
  }

  Future<bool> _saveReview(BookReview review) async {
    if (isClosed) return false;
    emit(state.copyWith(isSaving: true, errorMessage: null));
    final result = await _repository.saveReview(review);
    if (isClosed) return false;

    switch (result) {
      case Success():
        emit(state.copyWith(isSaving: false, errorMessage: null));
        return true;
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
        return false;
    }
  }
}
