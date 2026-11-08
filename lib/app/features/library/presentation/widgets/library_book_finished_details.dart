part of '../library_presentation_imports.dart';

class LibraryBookFinishedDetails extends StatelessWidget {
  const LibraryBookFinishedDetails({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    return <LibraryBookFinishedDetailsContentView, Widget>{
      LibraryBookFinishedDetailsContentView.empty: const SizedBox.shrink(),
      LibraryBookFinishedDetailsContentView.date: _finishedDate(cubit),
      LibraryBookFinishedDetailsContentView.rating: _rating(context, cubit),
      LibraryBookFinishedDetailsContentView.dateAndRating: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.tiny.value,
        children: [_finishedDate(cubit), _rating(context, cubit)],
      ),
    }[cubit.finishedDetailsContentView(book)]!;
  }

  Widget _finishedDate(LibraryCubit cubit) => CustomText(
    model: CustomTextModel(
      text: '${AppStrings.libraryFinishedOn} ${cubit.finishedDateLabel(book)}',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      fontSize: AppFontSize.tiny.value,
      color: AppColors.terracotta,
    ),
  );

  Widget _rating(BuildContext context, LibraryCubit cubit) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.tiny.value,
    children: [
      CustomText(
        model: CustomTextModel(
          text: AppStrings.ratingStar * cubit.ratingValue(book),
          color: AppColors.mustardGold,
        ),
      ),
      CustomText(
        model: CustomTextModel(
          text: AppStrings.ratingOutOfFive.replaceAll(
            '{rating}',
            '${cubit.ratingValue(book)}',
          ),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.warmGray,
            fontWeight: AppFontWeight.medium.value,
          ),
        ),
      ),
    ],
  );
}
