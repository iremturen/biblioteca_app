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
  Widget build(BuildContext context) => <LibraryPageView, Widget>{
    LibraryPageView.failure: SafeArea(
      child: StatusMessage(
        message: state.errorMessage ?? AppStrings.libraryLoadFailed,
        onRetry: () => onRetry(),
      ),
    ),
    LibraryPageView.content: SafeArea(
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
                    ...<bool, List<Widget>>{
                      true: const [
                        LinearProgressIndicator(
                          color: AppColors.primary,
                          backgroundColor: AppColors.softSage,
                        ),
                      ],
                      false: const [],
                    }[state.showStatusProgress]!,
                    ...<bool, List<Widget>>{
                      true: [
                        CustomText(
                          model: CustomTextModel(
                            text:
                                state.errorMessageWithReview(
                                  reviewStatus.errorMessage,
                                ) ??
                                '',
                            fontSize: AppFontSize.small.value,
                            color: AppColors.terracotta,
                          ),
                        ),
                      ],
                      false: const [],
                    }[state.errorMessageWithReview(reviewStatus.errorMessage) !=
                            null &&
                        state.books.isNotEmpty]!,
                    ...<bool, List<Widget>>{
                      true: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: CustomTextButton(
                            model: CustomTextButtonModel(
                              text: AppStrings.profileRetry,
                              onPressed: onRetry,
                              icon: Icons.refresh_rounded,
                            ),
                          ),
                        ),
                      ],
                      false: const [],
                    }[state.showFailureRetry]!,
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
            ...<bool, List<Widget>>{
              true: [
                SliverToBoxAdapter(
                  child: SizedBox(
                    height:
                        AppSizes.navBarContentClearance +
                        MediaQuery.viewPaddingOf(context).bottom,
                  ),
                ),
              ],
              false: const [],
            }[state.showBottomClearance]!,
          ],
        ),
      ),
    ),
  }[state.pageView]!;
}
