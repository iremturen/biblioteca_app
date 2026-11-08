part of '../common_widgets_imports.dart';

class BookRatingDialogStars extends StatelessWidget {
  const BookRatingDialogStars({
    super.key,
    required this.rating,
    required this.onSelected,
  });

  final int rating;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.small.value,
        vertical: AppSpacing.tiny.value,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
        border: Border.all(color: AppColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: AppColors.charcoal.withValues(
              alpha: AppOpacity.subtle.value,
            ),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          for (var star = 1; star <= AppSizes.ratingStarCount; star++)
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: IconButton(
                  tooltip: '$star',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: AppSizes.ratingStarSize,
                    height: AppSizes.ratingStarSize,
                  ),
                  onPressed: () => onSelected(star),
                  icon: Icon(
                    star <= rating
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: star <= rating
                        ? AppColors.mustardGold
                        : AppColors.warmGray,
                    size: AppSizes.ratingStarSize,
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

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

class BookRatingDialogActions extends StatelessWidget {
  const BookRatingDialogActions({
    super.key,
    required this.onCancel,
    required this.onConfirm,
  });

  final VoidCallback onCancel;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) => AppDialogActions(
    cancelLabel: AppStrings.libraryProgressCancel,
    confirmContent: FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.small.value,
        children: const [
          CustomIcon(model: CustomIconModel(icon: Icons.check_rounded)),
          CustomText(
            model: CustomTextModel(text: AppStrings.libraryRatingSave),
          ),
        ],
      ),
    ),
    onCancel: onCancel,
    onConfirm: onConfirm,
  );
}
