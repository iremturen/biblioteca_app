import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/author.dart';
import '../../domain/models/author_reference.dart';

part 'author_detail_state.freezed.dart';

enum AuthorDetailStatus { initial, loading, success, failure }

enum AuthorDetailView { loading, failure, content }

enum AuthorWorksView { loading, failure, empty, content }

enum AuthorWorksTailView { loading, failure, more, end }

extension AuthorDetailPresentation on AuthorDetailState {
  AuthorDetailView get view => switch ((author, status)) {
    (null, AuthorDetailStatus.loading) => AuthorDetailView.loading,
    (null, AuthorDetailStatus.failure) => AuthorDetailView.failure,
    _ => AuthorDetailView.content,
  };

  AuthorDetailView get summaryView => status == AuthorDetailStatus.failure
      ? AuthorDetailView.failure
      : AuthorDetailView.content;

  String get displayName =>
      author?.name.isNotEmpty == true ? author!.name : reference.name;

  String get photoUrl => author?.photoUrl ?? '';

  List<String> get lifeDates => [
    if (author?.birthDate != null)
      '${AppStrings.authorBorn} ${author!.birthDate}',
    if (author?.deathDate != null)
      '${AppStrings.authorDied} ${author!.deathDate}',
  ];

  AuthorWorksView get worksView =>
      switch ((isLoadingWorks, works, worksErrorMessage)) {
        (true, [], _) => AuthorWorksView.loading,
        (false, [], final String? message) when message != null =>
          AuthorWorksView.failure,
        (false, [], _) => AuthorWorksView.empty,
        _ => AuthorWorksView.content,
      };

  AuthorWorksTailView get worksTailView =>
      switch ((isLoadingMore, worksErrorMessage, hasReachedEnd)) {
        (true, _, _) => AuthorWorksTailView.loading,
        (false, final String? message, _) when message != null =>
          AuthorWorksTailView.failure,
        (false, null, false) => AuthorWorksTailView.more,
        _ => AuthorWorksTailView.end,
      };
}

/// Yazar detayı ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class AuthorDetailState with _$AuthorDetailState {
  const factory AuthorDetailState({
    required AuthorReference reference,
    @Default(AuthorDetailStatus.initial) AuthorDetailStatus status,
    Author? author,
    @Default([]) List<BookSummary> works,
    @Default(false) bool isLoadingWorks,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasReachedEnd,
    @Default(0) int nextOffset,
    String? errorMessage,
    String? worksErrorMessage,
    @Default(false) bool isBioExpanded,
  }) = _AuthorDetailState;
}
