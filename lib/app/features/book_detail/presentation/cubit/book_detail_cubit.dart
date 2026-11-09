import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/models/expandable_text_action_view.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../review/domain/repositories/review_repository.dart';
import '../../domain/repositories/book_detail_repository.dart';
import 'package:biblioteca/app/features/book_detail/presentation/book_detail_presentation_imports.dart';
import 'book_detail_state.dart';

enum BookDetailAuthorsView { unknown, list }

enum BookDetailAuthorLabelView { plain, linked }

enum BookDetailSubjectsView { empty, list }

/// Kitap detayı ekranının işlemlerini ve state geçişlerini yönetir.
class BookDetailCubit extends Cubit<BookDetailState> {
  final BookDetailRepository _repository;
  final ReviewRepository? _reviewRepository;
  final BookDetailReviewsMapper _reviewsMapper =
      const BookDetailReviewsMapper();
  _BookDetailReviewsRequest? _reviewsRequest;

  ExpandableTextActionView descriptionActionView(bool hasOverflow) =>
      switch ((hasOverflow, state.isDescriptionExpanded)) {
        (false, _) => ExpandableTextActionView.hidden,
        (true, false) => ExpandableTextActionView.expand,
        (true, true) => ExpandableTextActionView.collapse,
      };

  BookDetailCubit(this._repository, [this._reviewRepository])
    : super(const BookDetailState());

  int get contentIndex => switch (state.status) {
    BookDetailStatus.initial => 0,
    BookDetailStatus.loading => 1,
    BookDetailStatus.failure => 2,
    BookDetailStatus.success => 3,
  };

  int get pageContentIndex => switch ((state.summary, state.status)) {
    (null, BookDetailStatus.loading) => 0,
    (null, BookDetailStatus.failure) => 1,
    _ => 2,
  };

  int get reviewsContentIndex => switch (state.reviewsStatus) {
    BookDetailReviewsStatus.initial || BookDetailReviewsStatus.loading => 0,
    BookDetailReviewsStatus.failure => 1,
    BookDetailReviewsStatus.empty => 2,
    BookDetailReviewsStatus.success => 3,
  };

  String get title {
    final detailTitle = state.detail?.title;
    if (detailTitle != null && detailTitle.isNotEmpty) return detailTitle;
    return state.summary?.title ?? AppStrings.exploreUntitledBook;
  }

  List<AuthorReference> get authors {
    final names = state.summary?.authorNames ?? const <String>[];
    final detailKeys = state.detail?.authorKeys ?? const <String>[];
    final authorKeys = detailKeys.isNotEmpty
        ? detailKeys
        : state.summary?.authorKeys ?? const <String>[];
    return [
      for (var index = 0; index < names.length; index++)
        AuthorReference(
          authorId: index < authorKeys.length ? authorKeys[index] : '',
          name: names[index],
        ),
    ];
  }

  BookDetailAuthorsView get authorsView => authors.isEmpty
      ? BookDetailAuthorsView.unknown
      : BookDetailAuthorsView.list;
  bool get hasMultipleAuthors => authors.length > 1;
  BookDetailAuthorLabelView authorLabelView(AuthorReference author) =>
      author.authorId.isEmpty
      ? BookDetailAuthorLabelView.plain
      : BookDetailAuthorLabelView.linked;
  VoidCallback? authorSelectionAction(
    AuthorReference author,
    ValueChanged<AuthorReference> onSelected,
  ) => author.authorId.isEmpty ? null : () => onSelected(author);

  List<AuthorReference> get linkedAuthors => authors
      .where((author) => author.authorId.isNotEmpty)
      .toList(growable: false);
  bool get hasLinkedAuthors => linkedAuthors.isNotEmpty;
  bool get hasMoreLinkedAuthors => linkedAuthors.length > 2;
  BookDetailSubjectsView get subjectsView =>
      (state.detail?.subjects.isEmpty ?? true)
      ? BookDetailSubjectsView.empty
      : BookDetailSubjectsView.list;
  List<String> get visibleSubjects => (state.detail?.subjects ?? const [])
      .take(AppSizes.bookDetailVisibleSubjects)
      .toList(growable: false);
  bool get hasMoreSubjects =>
      (state.detail?.subjects.length ?? 0) > AppSizes.bookDetailVisibleSubjects;
  List<String> get allSubjects => state.detail?.subjects ?? const [];
  bool get hasFirstPublishDate => firstPublishDate != null;

  BookSummary get displayBook =>
      state.detail?.toSummary(carried: state.summary) ??
      state.summary ??
      const BookSummary(workId: '', title: '', authorNames: []);

  String? get coverUrl => state.detail?.coverUrl ?? state.summary?.coverUrl;

  String? get firstPublishDate =>
      state.detail?.firstPublishDate ??
      state.summary?.firstPublishYear?.toString();

  String get description =>
      state.detail?.description ?? AppStrings.bookDetailNoDescription;

  void toggleDescription() =>
      emit(state.copyWith(isDescriptionExpanded: !state.isDescriptionExpanded));

  Future<void> load(String workId, {BookSummary? summary}) async {
    emit(
      state.copyWith(
        status: BookDetailStatus.loading,
        summary: summary ?? state.summary,
        detail: null,
        errorMessage: null,
        isDescriptionExpanded: false,
      ),
    );
    final result = await _repository.loadBookDetail(workId);
    if (isClosed) return;

    switch (result) {
      case Success(value: final detail):
        emit(
          state.copyWith(
            status: BookDetailStatus.success,
            detail: detail,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            status: BookDetailStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> loadReviews({
    required String workId,
    required BookSummary book,
    required LibraryBook? ownBook,
    required String username,
    required String displayName,
    required Uint8List? photoBytes,
  }) async {
    _reviewsRequest = _BookDetailReviewsRequest(
      workId: workId,
      book: book,
      ownBook: ownBook,
      username: username,
      displayName: displayName,
      photoBytes: photoBytes,
    );
    await _fetchReviews();
  }

  Future<void> reloadReviews() => _fetchReviews();

  Future<void> _fetchReviews() async {
    final request = _reviewsRequest;
    final repository = _reviewRepository;
    if (request == null || repository == null) return;
    emit(
      state.copyWith(
        reviewsStatus: BookDetailReviewsStatus.loading,
        reviewsErrorMessage: null,
      ),
    );

    final result = await repository.loadBookReviews(request.workId);
    if (isClosed) return;
    switch (result) {
      case Success(value: final fetchedPosts):
        final posts = _reviewsMapper.preparePosts(
          fetchedPosts: fetchedPosts,
          fallbackBook: request.book,
          ownBook: request.ownBook,
          username: request.username,
          displayName: request.displayName,
          photoBytes: request.photoBytes,
        );
        emit(
          state.copyWith(
            reviewsStatus: posts.isEmpty
                ? BookDetailReviewsStatus.empty
                : BookDetailReviewsStatus.success,
            reviews: posts,
            reviewsErrorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            reviewsStatus: BookDetailReviewsStatus.failure,
            reviewsErrorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }
}

class _BookDetailReviewsRequest {
  const _BookDetailReviewsRequest({
    required this.workId,
    required this.book,
    required this.ownBook,
    required this.username,
    required this.displayName,
    required this.photoBytes,
  });

  final String workId;
  final BookSummary book;
  final LibraryBook? ownBook;
  final String username;
  final String displayName;
  final Uint8List? photoBytes;
}
