part of '../library_presentation_imports.dart';

class LibraryBookFinishedDetails extends StatelessWidget {
  const LibraryBookFinishedDetails({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.tiny.value,
      children: [
        for (final item in cubit.finishedDetailItems(book))
          <LibraryFinishedDetailItem, Widget>{
            LibraryFinishedDetailItem.finishedDate: CustomText(
              model: CustomTextModel(
                text:
                    '${AppStrings.libraryFinishedOn} ${formatDate(book.finishedAt!)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontSize: AppFontSize.tiny.value,
                color: AppColors.terracotta,
              ),
            ),
            LibraryFinishedDetailItem.rating: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.tiny.value,
              children: [
                CustomText(
                  model: CustomTextModel(
                    text: AppStrings.ratingStar * book.rating!,
                    color: AppColors.mustardGold,
                  ),
                ),
                CustomText(
                  model: CustomTextModel(
                    text: AppStrings.ratingOutOfFive.replaceAll(
                      '{rating}',
                      '${book.rating}',
                    ),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.warmGray,
                      fontWeight: AppFontWeight.medium.value,
                    ),
                  ),
                ),
              ],
            ),
          }[item]!,
      ],
    );
  }
}
