import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../review/domain/models/book_review_post.dart';
import '../../../library/domain/models/library_book.dart';

part 'community_state.freezed.dart';

enum CommunityStatus { initial, loading, loadingMore, success, empty, failure }

enum CommunityReaderStatus { initial, loading, success, failure }

@freezed
abstract class CommunityState with _$CommunityState {
  const factory CommunityState({
    @Default(CommunityStatus.initial) CommunityStatus status,
    @Default([]) List<BookReviewPost> posts,
    @Default('') String query,
    @Default(false) bool searchHasFocus,
    @Default(false) bool searchHasText,
    String? errorMessage,
    @Default(CommunityReaderStatus.initial) CommunityReaderStatus readerStatus,
    @Default([]) List<LibraryBook> readerBooks,
    @Default([]) List<BookReviewPost> readerReviews,
    String? readerErrorMessage,
  }) = _CommunityState;
}
