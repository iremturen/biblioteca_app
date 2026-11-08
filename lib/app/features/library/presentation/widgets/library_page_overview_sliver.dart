part of '../library_presentation_imports.dart';

class LibraryPageOverviewSliver extends StatelessWidget {
  const LibraryPageOverviewSliver({
    super.key,
    required this.state,
    required this.reviewStatus,
    required this.onRetry,
    required this.onFilterSelected,
    required this.onSearchChanged,
  });

  final LibraryState state;
  final ({bool isSaving, String? errorMessage}) reviewStatus;
  final Future<void> Function() onRetry;
  final ValueChanged<LibraryFilter> onFilterSelected;
  final ValueChanged<String> onSearchChanged;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    final errorMessage = cubit.pageIndicatorErrorMessage(
      reviewStatus.errorMessage,
    );
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.medium.value,
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSpacing.medium.value,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LibraryOverviewSection(
              state: state,
              onFilterSelected: onFilterSelected,
              onSearchChanged: onSearchChanged,
            ),
            <LibraryPageIndicatorsView, Widget>{
              LibraryPageIndicatorsView.hidden: const SizedBox.shrink(),
              LibraryPageIndicatorsView.visible: Padding(
                padding: EdgeInsets.only(top: AppSpacing.large.value),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    <LibraryPageIndicatorView, Widget>{
                      LibraryPageIndicatorView.hidden: const SizedBox.shrink(),
                      LibraryPageIndicatorView.visible: Align(
                        alignment: Alignment.centerLeft,
                        child: CustomLoading(
                          model: CustomLoadingModel(
                            size: AppLoadingSize.small.value,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    }[cubit.pageIndicatorView(
                      LibraryPageIndicator.progress,
                      isReviewSaving: reviewStatus.isSaving,
                      reviewError: reviewStatus.errorMessage,
                    )]!,
                    <LibraryPageIndicatorView, Widget>{
                      LibraryPageIndicatorView.hidden: const SizedBox.shrink(),
                      LibraryPageIndicatorView.visible: CustomText(
                        model: CustomTextModel(
                          text: errorMessage,
                          fontSize: AppFontSize.small.value,
                          color: AppColors.terracotta,
                        ),
                      ),
                    }[cubit.pageIndicatorView(
                      LibraryPageIndicator.error,
                      isReviewSaving: reviewStatus.isSaving,
                      reviewError: reviewStatus.errorMessage,
                    )]!,
                    <LibraryPageIndicatorView, Widget>{
                      LibraryPageIndicatorView.hidden: const SizedBox.shrink(),
                      LibraryPageIndicatorView.visible: Align(
                        alignment: Alignment.centerLeft,
                        child: CustomTextButton(
                          model: CustomTextButtonModel(
                            text: AppStrings.profileRetry,
                            onPressed: onRetry,
                            icon: Icons.refresh_rounded,
                          ),
                        ),
                      ),
                    }[cubit.pageIndicatorView(
                      LibraryPageIndicator.retry,
                      isReviewSaving: reviewStatus.isSaving,
                      reviewError: reviewStatus.errorMessage,
                    )]!,
                  ],
                ),
              ),
            }[cubit.pageIndicatorsView(
              isReviewSaving: reviewStatus.isSaving,
              reviewError: reviewStatus.errorMessage,
            )]!,
          ],
        ),
      ),
    );
  }
}
