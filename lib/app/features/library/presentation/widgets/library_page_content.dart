part of '../library_presentation_imports.dart';

class LibraryPageContent extends StatelessWidget {
  const LibraryPageContent({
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
    return SafeArea(
      top: false,
      bottom: false,
      child: RefreshIndicator(
        onRefresh: onRetry,
        color: AppColors.primary,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            LibraryPageOverviewSliver(
              state: state,
              reviewStatus: reviewStatus,
              onRetry: onRetry,
              onFilterSelected: onFilterSelected,
              onSearchChanged: onSearchChanged,
            ),
            LibraryBooksSliver(
              state: state,
              onRatingSelected: onRatingSelected,
              onNoteSelected: onNoteSelected,
              isReviewSaving: reviewStatus.isSaving,
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: {
                  true:
                      AppSizes.navBarContentClearance +
                      MediaQuery.viewPaddingOf(context).bottom,
                  false: 0.0,
                }[cubit.showBooksBottomClearance]!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
