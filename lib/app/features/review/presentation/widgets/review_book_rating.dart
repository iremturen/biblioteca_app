part of '../review_presentation_imports.dart';

class ReviewBookRating extends StatelessWidget {
  const ReviewBookRating({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) => <ReviewBookRatingView, Widget>{
    ReviewBookRatingView.hidden: const SizedBox.shrink(),
    ReviewBookRatingView.visible: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.tiny.value,
      children: [
        CustomIcon(
          model: CustomIconModel(
            icon: CupertinoIcons.star_fill,
            size: AppFontSize.regular.value,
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
              color: AppColors.charcoal,
              fontWeight: AppFontWeight.medium.value,
            ),
          ),
        ),
      ],
    ),
  }[context.read<ReviewCubit>().ratingView(book)]!;
}
