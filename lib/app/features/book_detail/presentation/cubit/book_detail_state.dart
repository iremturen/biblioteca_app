import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../library/presentation/cubit/library_state.dart';
import '../../domain/models/book_detail.dart';

part 'book_detail_state.freezed.dart';

enum BookDetailStatus { initial, loading, success, failure }

enum BookDetailPageView { loading, failure, content }

enum BookDetailSectionsView { loading, failure, success, empty }

extension BookDetailPresentation on BookDetailState {
  BookDetailPageView get pageView => switch ((summary, status)) {
    (null, BookDetailStatus.loading) => BookDetailPageView.loading,
    (null, BookDetailStatus.failure) => BookDetailPageView.failure,
    _ => BookDetailPageView.content,
  };

  BookDetailSectionsView get sectionsView => switch (status) {
    BookDetailStatus.loading => BookDetailSectionsView.loading,
    BookDetailStatus.failure => BookDetailSectionsView.failure,
    BookDetailStatus.success => BookDetailSectionsView.success,
    BookDetailStatus.initial => BookDetailSectionsView.empty,
  };

  bool get hasLibraryBook => summary != null || detail != null;
  BookSummary? get libraryBook =>
      detail?.toSummary(carried: summary) ?? summary;
  List<String> get authorNames => summary?.authorNames ?? const [];
  List<String> get authorKeys => detail?.authorKeys.isNotEmpty == true
      ? detail!.authorKeys
      : summary?.authorKeys ?? const [];

  List<AuthorReference> get authors => [
    for (var index = 0; index < authorNames.length; index++)
      AuthorReference(
        authorId: index < authorKeys.length ? authorKeys[index] : '',
        name: authorNames[index],
      ),
  ];

  String get displayTitle => detail?.title.isNotEmpty == true
      ? detail!.title
      : summary?.title ?? AppStrings.exploreUntitledBook;
  String? get coverUrl => detail?.coverUrl ?? summary?.coverUrl;
  String? get publishDate =>
      detail?.firstPublishDate ?? summary?.firstPublishYear?.toString();
  String get description =>
      detail?.description ?? AppStrings.bookDetailNoDescription;
  List<String> get subjects => detail?.subjects ?? const [];
  String get failureText => errorMessage ?? AppStrings.bookDetailFailed;
}

extension BookDetailLibraryPresentation on LibraryShelfStatus {
  String get bookDetailLabel => switch (this) {
    LibraryShelfStatus.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading => AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished => AppStrings.libraryShelfFinished,
  };
}

extension BookDetailLibraryLookup on LibraryState {
  LibraryBook? bookForWorkId(String workId) =>
      books.where((book) => book.book.workId == workId).firstOrNull;
}

/// Kitap detayı ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class BookDetailState with _$BookDetailState {
  const factory BookDetailState({
    @Default(BookDetailStatus.initial) BookDetailStatus status,
    BookSummary? summary,
    BookDetail? detail,
    String? errorMessage,
    @Default(false) bool isDescriptionExpanded,
  }) = _BookDetailState;
}
