import '../../domain/models/author.dart';
import '../../domain/models/author_reference.dart';
import '../../../../common/domain/models/book_summary.dart';

enum AuthorDetailStatus { initial, loading, success, failure }

class AuthorDetailState {
  const AuthorDetailState({
    required this.reference,
    this.status = AuthorDetailStatus.initial,
    this.author,
    this.works = const [],
    this.isLoadingWorks = false,
    this.isLoadingMore = false,
    this.hasReachedEnd = false,
    this.nextOffset = 0,
    this.errorMessage,
    this.worksErrorMessage,
    this.isBioExpanded = false,
  });

  final AuthorReference reference;
  final AuthorDetailStatus status;
  final Author? author;
  final List<BookSummary> works;
  final bool isLoadingWorks;
  final bool isLoadingMore;
  final bool hasReachedEnd;
  final int nextOffset;
  final String? errorMessage;
  final String? worksErrorMessage;
  final bool isBioExpanded;

  AuthorDetailState copyWith({
    AuthorDetailStatus? status,
    Author? author,
    List<BookSummary>? works,
    bool? isLoadingWorks,
    bool? isLoadingMore,
    bool? hasReachedEnd,
    int? nextOffset,
    String? errorMessage,
    String? worksErrorMessage,
    bool clearErrorMessage = false,
    bool clearWorksErrorMessage = false,
    bool? isBioExpanded,
  }) {
    return AuthorDetailState(
      reference: reference,
      status: status ?? this.status,
      author: author ?? this.author,
      works: works ?? this.works,
      isLoadingWorks: isLoadingWorks ?? this.isLoadingWorks,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      nextOffset: nextOffset ?? this.nextOffset,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
      worksErrorMessage: clearWorksErrorMessage
          ? null
          : worksErrorMessage ?? this.worksErrorMessage,
      isBioExpanded: isBioExpanded ?? this.isBioExpanded,
    );
  }
}
