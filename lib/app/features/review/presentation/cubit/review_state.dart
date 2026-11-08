import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_state.freezed.dart';

/// Kitap değerlendirme ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class ReviewState with _$ReviewState {
  const factory ReviewState({
    @Default(false) bool isSaving,
    @Default(0) int selectedRating,
    @Default('') String noteInput,
    @Default('') String searchQuery,
    @Default(false) bool searchHasFocus,
    @Default(false) bool searchHasText,
    String? errorMessage,
  }) = _ReviewState;
}
