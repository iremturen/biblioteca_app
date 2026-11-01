import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/author.dart';
import '../../domain/models/author_reference.dart';

part 'author_detail_state.freezed.dart';

enum AuthorDetailStatus { initial, loading, success, failure }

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
