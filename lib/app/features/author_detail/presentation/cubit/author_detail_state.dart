import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/author.dart';
import '../../domain/models/author_reference.dart';

part 'author_detail_state.freezed.dart';

enum AuthorDetailStatus { initial, loading, success, failure }

enum AuthorDetailPageView { loading, error, content }

enum AuthorSummaryView { error, biography }

enum AuthorWorksView { loading, error, empty, list }

enum AuthorWorksFooterView { loading, error, spacer, none }

enum AuthorPhotoView { placeholder, image }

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

extension AuthorDetailStatePresentation on AuthorDetailState {
  AuthorDetailPageView get pageView => switch ((author, status)) {
    (null, AuthorDetailStatus.loading) => AuthorDetailPageView.loading,
    (null, AuthorDetailStatus.failure) => AuthorDetailPageView.error,
    _ => AuthorDetailPageView.content,
  };
  AuthorSummaryView get summaryView => status == AuthorDetailStatus.failure
      ? AuthorSummaryView.error
      : AuthorSummaryView.biography;
  AuthorWorksView get worksView => switch ((
    isLoadingWorks && works.isEmpty,
    worksErrorMessage != null && works.isEmpty,
    works.isEmpty,
  )) {
    (true, _, _) => AuthorWorksView.loading,
    (_, true, _) => AuthorWorksView.error,
    (_, _, true) => AuthorWorksView.empty,
    _ => AuthorWorksView.list,
  };
  AuthorWorksFooterView get worksFooterView =>
      switch ((isLoadingMore, worksErrorMessage != null, hasReachedEnd)) {
        (true, _, _) => AuthorWorksFooterView.loading,
        (_, true, _) => AuthorWorksFooterView.error,
        (_, _, false) => AuthorWorksFooterView.spacer,
        _ => AuthorWorksFooterView.none,
      };
  AuthorPhotoView get photoView => author?.photoUrl == null
      ? AuthorPhotoView.placeholder
      : AuthorPhotoView.image;
  String get biography => author?.bio ?? AppStrings.authorNoBiography;
  List<String> get lifeDateLabels => [
    author?.birthDate == null
        ? null
        : '${AppStrings.authorBorn} ${author!.birthDate}',
    author?.deathDate == null
        ? null
        : '${AppStrings.authorDied} ${author!.deathDate}',
  ].whereType<String>().toList();
  String get displayName =>
      author?.name.trim().isNotEmpty == true ? author!.name : reference.name;
}
