import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_state.freezed.dart';

@freezed
abstract class ReviewState with _$ReviewState {
  const factory ReviewState({
    @Default(false) bool isSaving,
    @Default(0) int selectedRating,
    @Default('') String noteInput,
    String? errorMessage,
  }) = _ReviewState;
}
