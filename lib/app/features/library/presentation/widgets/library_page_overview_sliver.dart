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
    final errorMessage = reviewStatus.errorMessage ?? state.errorMessage;
    return SliverPadding(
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
                LibraryPageIndicator.progress: const LinearProgressIndicator(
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
    );
  }
}
