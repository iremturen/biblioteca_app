import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/models/expandable_text_action_view.dart';

import '../../../../../app/common/constants/app_sizes.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/models/book_card_presentation.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/models/author.dart';
import '../../domain/models/author_reference.dart';
import '../../domain/models/author_works_page.dart';
import '../../domain/repositories/author_detail_repository.dart';
import '../../../../common/domain/models/book_summary.dart';
import 'author_detail_state.dart';

/// Yazar detayı ekranının işlemlerini ve state geçişlerini yönetir.
class AuthorDetailCubit extends Cubit<AuthorDetailState> {
  AuthorDetailCubit(this._repository, AuthorReference reference)
    : super(AuthorDetailState(reference: reference));

  final AuthorDetailRepository _repository;
  int _generation = 0;

  final ScrollController scrollController = ScrollController();

  @override
  Future<void> close() async {
    scrollController.dispose();
    await super.close();
  }

  void toggleBioExpanded() =>
      emit(state.copyWith(isBioExpanded: !state.isBioExpanded));

  ExpandableTextActionView bioActionView(bool hasOverflow, bool expanded) =>
      switch ((hasOverflow, expanded)) {
        (false, _) => ExpandableTextActionView.hidden,
        (true, false) => ExpandableTextActionView.expand,
        (true, true) => ExpandableTextActionView.collapse,
      };

  BookCardPresentation bookListCardPresentation(
    BookSummary book, {
    required String fallbackAuthorName,
  }) {
    final authorName = book.authorNames.isEmpty
        ? fallbackAuthorName
        : book.authorNames.join(', ');
    final author = authorName.isEmpty
        ? AppStrings.exploreUnknownAuthor
        : authorName;
    return BookCardPresentation(
      details: [
        BookCardDetail(
          text: author,
          fontSize: AppFontSize.small.value,
          maxLines: AppSizes.bookListAuthorMaxLines,
        ),
        if (book.firstPublishYear case final year?)
          BookCardDetail(
            text: '$year',
            fontSize: AppFontSize.tiny.value,
            maxLines: 1,
          ),
      ],
    );
  }

  Future<void> load() async {
    final generation = ++_generation;
    emit(
      state.copyWith(
        status: AuthorDetailStatus.loading,
        isLoadingWorks: true,
        isLoadingMore: false,
        hasReachedEnd: false,
        nextOffset: 0,
        works: const [],
        errorMessage: null,
        worksErrorMessage: null,
      ),
    );

    final authorFuture = _repository.loadAuthor(state.reference.authorId);
    final worksFuture = _repository.loadAuthorWorks(
      state.reference.authorId,
      0,
    );
    final authorResult = await authorFuture;
    if (isClosed || generation != _generation) return;
    _applyAuthorResult(authorResult);

    final worksResult = await worksFuture;
    if (isClosed || generation != _generation) return;
    _applyWorksResult(worksResult, append: false);
  }

  Future<void> retryAuthor() async {
    emit(
      state.copyWith(status: AuthorDetailStatus.loading, errorMessage: null),
    );
    final result = await _repository.loadAuthor(state.reference.authorId);
    if (isClosed) return;
    _applyAuthorResult(result);
  }

  Future<void> retryWorks() async {
    if (state.isLoadingWorks || state.isLoadingMore) return;
    emit(state.copyWith(isLoadingWorks: true, worksErrorMessage: null));
    final result = await _repository.loadAuthorWorks(
      state.reference.authorId,
      0,
    );
    if (isClosed) return;
    _applyWorksResult(result, append: false);
  }

  Future<void> loadMoreWorks() async {
    if (state.isLoadingWorks || state.isLoadingMore || state.hasReachedEnd) {
      return;
    }
    final generation = _generation;
    final offset = state.nextOffset;
    emit(state.copyWith(isLoadingMore: true, worksErrorMessage: null));
    final result = await _repository.loadAuthorWorks(
      state.reference.authorId,
      offset,
    );
    if (isClosed || generation != _generation) return;
    _applyWorksResult(result, append: true);
  }

  bool handleScrollNotification(ScrollNotification notification) {
    if (notification is ScrollUpdateNotification &&
        notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter <
            AppSizes.authorWorksPaginationThreshold) {
      loadMoreWorks();
    }
    return false;
  }

  void scrollToTop() {
    if (!scrollController.hasClients) return;
    scrollController.animateTo(
      0,
      duration: const Duration(
        milliseconds: AppSizes.scrollToTopAnimationMilliseconds,
      ),
      curve: Curves.easeOutCubic,
    );
  }

  void _applyAuthorResult(Result<Author> result) {
    switch (result) {
      case Success(value: final author):
        emit(
          state.copyWith(
            status: AuthorDetailStatus.success,
            author: author,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            status: AuthorDetailStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  void _applyWorksResult(
    Result<AuthorWorksPage> result, {
    required bool append,
  }) {
    switch (result) {
      case Success(value: final page):
        final works = _uniqueWorks(
          append ? [...state.works, ...page.books] : page.books,
        );
        emit(
          state.copyWith(
            works: works,
            nextOffset: page.nextOffset,
            hasReachedEnd: !page.hasMore || page.books.isEmpty,
            isLoadingWorks: false,
            isLoadingMore: false,
            worksErrorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isLoadingWorks: false,
            isLoadingMore: false,
            worksErrorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  List<BookSummary> _uniqueWorks(List<BookSummary> works) {
    final unique = <String, BookSummary>{};
    for (final book in works) {
      unique.putIfAbsent(book.workId, () => book);
    }
    return unique.values.toList();
  }
}
