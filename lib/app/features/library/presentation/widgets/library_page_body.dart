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
    return <int, Widget Function()>{
      0: () => SafeArea(
        child: StatusMessage(
          message: state.errorMessage ?? AppStrings.libraryLoadFailed,
          onRetry: onRetry,
        ),
      ),
      1: () => _content(context, cubit),
    }[cubit.pageContentIndex]!();
  }

  Widget _content(BuildContext context, LibraryCubit cubit) {
    final errorMessage = reviewStatus.errorMessage ?? state.errorMessage;
    return SafeArea(
      top: false,
      bottom: false,
      child: RefreshIndicator(
        onRefresh: () => onRetry(),
        color: AppColors.primary,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.medium.value,
                AppSpacing.large.value,
                AppSpacing.large.value,
                AppSpacing.medium.value,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  spacing: AppSpacing.large.value,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LibraryOverviewSection(
                      state: state,
                      onFilterSelected: onFilterSelected,
                      onSearchChanged: onSearchChanged,
                    ),
                    for (final indicator in cubit.pageIndicators(
                      isReviewSaving: reviewStatus.isSaving,
                      reviewError: reviewStatus.errorMessage,
                    ))
                      <LibraryPageIndicator, Widget>{
                        LibraryPageIndicator.progress:
                            const LinearProgressIndicator(
                              color: AppColors.primary,
                              backgroundColor: AppColors.softSage,
                            ),
                        LibraryPageIndicator.error: CustomText(
                          model: CustomTextModel(
                            text: errorMessage ?? '',
                            fontSize: AppFontSize.small.value,
                            color: AppColors.terracotta,
                          ),
                        ),
                        LibraryPageIndicator.retry: Align(
                          alignment: Alignment.centerLeft,
                          child: CustomTextButton(
                            model: CustomTextButtonModel(
                              text: AppStrings.profileRetry,
                              onPressed: onRetry,
                              icon: Icons.refresh_rounded,
                            ),
                          ),
                        ),
                      }[indicator]!,
                  ],
                ),
              ),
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
