class ReviewState {
  const ReviewState({
    this.isSaving = false,
    this.selectedRating = 0,
    this.noteInput = '',
    this.errorMessage,
  });

  final bool isSaving;
  final int selectedRating;
  final String noteInput;
  final String? errorMessage;

  ReviewState copyWith({
    bool? isSaving,
    int? selectedRating,
    String? noteInput,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) => ReviewState(
    isSaving: isSaving ?? this.isSaving,
    selectedRating: selectedRating ?? this.selectedRating,
    noteInput: noteInput ?? this.noteInput,
    errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
  );
}
