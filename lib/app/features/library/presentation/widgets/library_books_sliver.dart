part of '../library_presentation_imports.dart';

class LibraryBooksSliver extends StatelessWidget {
  const LibraryBooksSliver({
    super.key,
    required this.state,
    required this.onRatingSelected,
    required this.onNoteSelected,
    required this.isReviewSaving,
  });

  final LibraryState state;
  final ValueChanged<({LibraryBook book, int rating})> onRatingSelected;
  final ValueChanged<({LibraryBook book, String note})> onNoteSelected;
  final bool isReviewSaving;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    return <LibraryBooksSliverView, Widget>{
      LibraryBooksSliverView.loading: SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: CustomLoading(
            model: CustomLoadingModel(
              size: AppLoadingSize.large.value,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
      LibraryBooksSliverView.empty: const SliverFillRemaining(
        hasScrollBody: false,
        child: StatusMessage(
          message: AppStrings.libraryEmpty,
          messageColor: AppColors.warmGray,
        ),
      ),
      LibraryBooksSliverView.noResults: SliverFillRemaining(
        hasScrollBody: false,
        child: StatusMessage(
          message: cubit.filteredBooksEmptyMessage,
          messageColor: AppColors.warmGray,
        ),
      ),
      LibraryBooksSliverView.books: SliverPadding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.large.value,
          0,
          AppSpacing.large.value,
          AppSizes.navBarContentClearance +
              MediaQuery.viewPaddingOf(context).bottom,
        ),
        sliver: SliverList.builder(
          itemCount: state.filteredBooks.length,
          itemBuilder: (context, index) {
            final libraryBook = state.filteredBooks[index];
            return Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.medium.value),
              child: LibraryBookCard(
                book: libraryBook,
                isBusy: state.isMutating || isReviewSaving,
                onBookSelected: () => context.openBookDetail(libraryBook.book),
                onShelfSelected: (shelf) => context
                    .read<LibraryCubit>()
                    .updateShelf(libraryBook.book.workId, shelf),
                onProgressSelected: (pages) =>
                    context.read<LibraryCubit>().updateProgress(
                      libraryBook.book.workId,
                      pages.$1,
                      pages.$2,
                    ),
                onRatingSelected: (rating) =>
                    onRatingSelected((book: libraryBook, rating: rating)),
                onNoteSelected: (note) =>
                    onNoteSelected((book: libraryBook, note: note)),
                onRemove: () => context.read<LibraryCubit>().removeBook(
                  libraryBook.book.workId,
                ),
              ),
            );
          },
        ),
      ),
    }[cubit.booksSliverView]!;
  }
}
