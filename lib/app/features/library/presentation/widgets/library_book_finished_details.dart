part of '../library_presentation_imports.dart';

class LibraryBookFinishedDetails extends StatelessWidget {
  const LibraryBookFinishedDetails({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.tiny.value,
      children: [
        <bool, Widget>{
          true: CustomText(
            model: CustomTextModel(
              text:
                  '${AppStrings.libraryFinishedOn} ${formatDate(book.finishedAt ?? DateTime.fromMillisecondsSinceEpoch(0))}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              fontSize: AppFontSize.tiny.value,
              color: AppColors.terracotta,
            ),
          ),
          false: const SizedBox.shrink(),
        }[book.finishedAt != null]!,
        <bool, Widget>{
          true: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.tiny.value,
            children: [
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.ratingStar * (book.rating ?? 0),
                  color: AppColors.mustardGold,
                ),
              ),
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.ratingOutOfFive.replaceAll(
                    '{rating}',
                    '${book.rating ?? 0}',
                  ),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.warmGray,
                    fontWeight: AppFontWeight.medium.value,
                  ),
                ),
              ),
            ],
          ),
          false: const SizedBox.shrink(),
        }[book.rating != null]!,
      ],
    );
  }
}
