import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/widgets.dart';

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

  int reviewPageContentIndex({
    required LibraryLoadStatus libraryStatus,
    required List<LibraryBook> libraryBooks,
    required List<LibraryBook> filteredBooks,
  }) {
    if (libraryStatus == LibraryLoadStatus.loading && libraryBooks.isEmpty) {
      return 0;
    }
    if (libraryStatus == LibraryLoadStatus.failure && libraryBooks.isEmpty) {
      return 1;
    }
    if (filteredBooks.isEmpty) return 2;
    return 3;
  }

  String reviewEmptyMessage(String query) => query.trim().isEmpty
      ? AppStrings.reviewEmpty
      : AppStrings.reviewSearchEmpty;

  bool showReviewError(String? message, List<LibraryBook> books) =>
      message != null && books.isNotEmpty;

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

  void beginRating(int? rating) {
    emit(state.copyWith(selectedRating: rating ?? 0, errorMessage: null));
  }

  void selectRating(int rating) {
    emit(state.copyWith(selectedRating: rating));
  }

  void beginNote(String? note) {
    emit(state.copyWith(noteInput: note ?? '', errorMessage: null));
  }

  void updateNoteInput(String value) {
    emit(state.copyWith(noteInput: value));
  }

  void clearDialog() {
    emit(state.copyWith(selectedRating: 0, noteInput: ''));
  }

  Future<bool> saveRating(String workId, int rating) =>
      _saveReview(BookReview(workId: workId, rating: rating));

  Future<bool> saveNote(String workId, String note) =>
      _saveReview(BookReview(workId: workId, note: note.trim()));

  Future<bool> deleteReview(String workId) async {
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
