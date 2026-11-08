import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_state.freezed.dart';

enum ReviewPageContentView { loading, failure, empty, books }

enum ReviewErrorView { hidden, visible }

enum ReviewBookRatingView { hidden, visible }

enum ReviewBookNoteView { hidden, visible }

enum ReviewPageActionView { cancelled, saved, failed }

/// Kitap değerlendirme ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class ReviewState with _$ReviewState {
  const factory ReviewState({
    @Default(false) bool isSaving,
    @Default('') String searchQuery,
    @Default(false) bool searchHasFocus,
    @Default(false) bool searchHasText,
    String? errorMessage,
  }) = _ReviewState;
}
