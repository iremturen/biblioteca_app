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
    final cubit = context.read<LibraryCubit>();
    final readingBooks = state.currentlyReadingBooks
        .take(AppSizes.homeCurrentlyReadingBookLimit)
        .toList(growable: false);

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
        IndexedStack(
          index: cubit.currentlyReadingView.index,
          children: [
            Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
            StatusMessage(
              message: state.errorMessage ?? AppStrings.libraryLoadFailed,
              onRetry: cubit.load,
            ),
            const StatusMessage(
              message: AppStrings.libraryCurrentlyReadingEmpty,
              messageColor: AppColors.warmGray,
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.small.value,
              ),
              itemCount: readingBooks.length,
              itemBuilder: (context, index) {
                final book = readingBooks[index];
                return LibraryBookCard(
                  book: book,
                  isBusy: state.isMutating,
                  onBookSelected: () => context.openBookDetail(book.book),
                  onShelfSelected: (shelf) =>
                      cubit.updateShelf(book.book.workId, shelf),
                  onProgressSelected: (pages) => cubit.updateProgress(
                    book.book.workId,
                    pages.$1,
                    pages.$2,
                  ),
                  onRatingSelected: (_) {},
                  onNoteSelected: (_) {},
                  onRemove: () => cubit.removeBook(book.book.workId),
                  showShelfActions: false,
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
