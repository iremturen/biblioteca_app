part of '../book_detail_presentation_imports.dart';

class BookDetailSubjects extends StatelessWidget {
  const BookDetailSubjects({super.key, required this.subjects});

  final List<String> subjects;

  @override
  Widget build(BuildContext context) => <bool, Widget>{
    true: BookDetailSection(
      title: AppStrings.bookDetailSubjects,
      child: CustomText(
        model: CustomTextModel(
          text: AppStrings.bookDetailNoSubjects,
          fontSize: AppFontSize.small.value,
          color: AppColors.warmGray,
        ),
      ),
    ),
    false: BookDetailSection(
      title: AppStrings.bookDetailSubjects,
      child: Wrap(
        spacing: AppSpacing.extraSmall.value,
        runSpacing: AppSpacing.extraSmall.value,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final subject in subjects.take(
            AppSizes.bookDetailVisibleSubjects,
          ))
            CustomChip(
              label: subject,
              backgroundColor: AppColors.terracotta.withValues(
                alpha: AppOpacity.subtle.value,
              ),
              textColor: AppColors.terracotta,
              borderColor: AppColors.terracotta,
              fontSize: AppFontSize.tiny,
            ),
          <bool, Widget>{
            true: CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.bookDetailShowAllSubjects,
                onPressed: () => AppBottomSheet.show<void>(
                  context,
                  title: AppStrings.bookDetailSubjects,
                  color: AppColors.terracotta,
                  opacity: AppOpacity.subtle.value,
                  items: [
                    for (final subject in subjects)
                      AppBottomSheetItem(label: subject),
                  ],
                ),
                color: AppColors.terracotta,
                fontSize: AppFontSize.small.value,
                fontWeight: AppFontWeight.bold.value,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.small.value,
                ),
                isCompact: true,
              ),
            ),
            false: const SizedBox.shrink(),
          }[subjects.length > AppSizes.bookDetailVisibleSubjects]!,
        ],
      ),
    ),
  }[subjects.isEmpty]!;
}
