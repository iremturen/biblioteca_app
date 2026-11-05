part of '../home_presentation_imports.dart';

class HomeCurrentlyReadingSection extends StatelessWidget {
  const HomeCurrentlyReadingSection({
    super.key,
    required this.state,
    required this.onSeeAll,
  });

  final LibraryState state;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final readingBooks = state.currentlyReadingBooks
        .take(AppSizes.homeCurrentlyReadingBookLimit)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.small.value,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              model: CustomTextModel(
                text: AppStrings.libraryCurrentlyReading,
                fontSize: AppFontSize.large.value,
                fontWeight: FontWeight.bold,
              ),
            ),
            CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.librarySeeAll,
                onPressed: onSeeAll,
              ),
            ),
          ],
        ),
        if (state.status == LibraryLoadStatus.loading && state.books.isEmpty)
          const LinearProgressIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.softSage,
          )
        else if (readingBooks.isEmpty &&
            state.status == LibraryLoadStatus.failure)
          StatusMessage(
            message: state.errorMessage ?? AppStrings.libraryLoadFailed,
            onRetry: context.read<LibraryCubit>().load,
          )
        else if (readingBooks.isEmpty)
          const StatusMessage(
            message: AppStrings.libraryCurrentlyReadingEmpty,
            messageColor: AppColors.warmGray,
          )
        else
          for (final book in readingBooks)
            LibraryBookCard(
              book: book,
              isBusy: state.isMutating,
              onBookSelected: () => context.openBookDetail(book.book),
              onShelfSelected: (shelf) => context
                  .read<LibraryCubit>()
                  .updateShelf(book.book.workId, shelf),
              onProgressSelected: (pages) => context
                  .read<LibraryCubit>()
                  .updateProgress(book.book.workId, pages.$1, pages.$2),
              onRatingSelected: (_) {},
              onNoteSelected: (_) {},
              onRemove: () =>
                  context.read<LibraryCubit>().removeBook(book.book.workId),
              showShelfActions: false,
            ),
      ],
    );
  }
}
