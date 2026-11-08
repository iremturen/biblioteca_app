part of '../library_presentation_imports.dart';

class LibraryBookProgressDisplay extends StatelessWidget {
  const LibraryBookProgressDisplay({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    final progressPercent = book.effectiveProgressPercent;

    return CustomContainer(
      model: CustomContainerModel(
        padding: EdgeInsets.all(AppSpacing.small.value),
        decoration: BoxDecoration(
          color: AppColors.searchField.withValues(
            alpha: AppOpacity.muted.value,
          ),
          borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.small.value,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomText(
                    model: CustomTextModel(
                      text: <LibraryPageCountView, String>{
                        LibraryPageCountView.configured: cubit
                            .progressPageCountLabel(book),
                        LibraryPageCountView.missing:
                            AppStrings.libraryProgressPageCountNotSet,
                      }[cubit.pageCountView(book)]!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmGray,
                        fontWeight: AppFontWeight.bold.value,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.small.value),
                CustomText(
                  model: CustomTextModel(
                    text: AppStrings.percentValue.replaceAll(
                      '{value}',
                      '$progressPercent',
                    ),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
                ),
              ],
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(
                AppBorderRadius.circular.value,
              ),
              child: LinearProgressIndicator(
                value: progressPercent / 100,
                minHeight: AppSpacing.compact.value,
                color: AppColors.primary,
                backgroundColor: AppColors.white.withValues(
                  alpha: AppOpacity.high.value,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
