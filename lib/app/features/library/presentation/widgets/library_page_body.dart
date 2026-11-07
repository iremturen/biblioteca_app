part of '../library_presentation_imports.dart';

class LibraryPageBody extends StatelessWidget {
  const LibraryPageBody({
    super.key,
    required this.state,
    required this.reviewStatus,
    required this.onRetry,
    required this.onFilterSelected,
    required this.onSearchChanged,
    required this.onRatingSelected,
    required this.onNoteSelected,
  });

  final LibraryState state;
  final ({bool isSaving, String? errorMessage}) reviewStatus;
  final Future<void> Function() onRetry;
  final ValueChanged<LibraryFilter> onFilterSelected;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<({LibraryBook book, int rating})> onRatingSelected;
  final ValueChanged<({LibraryBook book, String note})> onNoteSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    return <LibraryPageBodyView, Widget>{
      LibraryPageBodyView.failure: SafeArea(
        child: StatusMessage(
          message: state.errorMessage ?? AppStrings.libraryLoadFailed,
          onRetry: onRetry,
        ),
      ),
      LibraryPageBodyView.content: LibraryPageContent(
        state: state,
        reviewStatus: reviewStatus,
        onRetry: onRetry,
        onFilterSelected: onFilterSelected,
        onSearchChanged: onSearchChanged,
        onRatingSelected: onRatingSelected,
        onNoteSelected: onNoteSelected,
      ),
    }[cubit.pageBodyView]!;
  }
}
