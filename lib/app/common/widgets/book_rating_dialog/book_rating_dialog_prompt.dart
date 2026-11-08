part of '../common_widgets_imports.dart';

class BookRatingDialogPrompt extends StatelessWidget {
  const BookRatingDialogPrompt({super.key, required this.rating});

  final int rating;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: const Duration(
      milliseconds: AppSizes.ratingAnimationMilliseconds,
    ),
    child: CustomText(
      key: ValueKey(rating),
      model: CustomTextModel(
        text: <bool, String>{
          true: AppStrings.libraryRatingPrompt,
          false: AppStrings.ratingOutOfFiveSpaced.replaceAll(
            '{rating}',
            '$rating',
          ),
        }[rating == 0]!,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: rating == 0 ? AppColors.warmGray : AppColors.primary,
          fontWeight: AppFontWeight.medium.value,
        ),
      ),
    ),
  );
}
