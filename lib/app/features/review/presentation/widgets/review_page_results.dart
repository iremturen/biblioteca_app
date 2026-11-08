part of '../review_presentation_imports.dart';

class ReviewPageResults extends StatelessWidget {
  const ReviewPageResults({
    super.key,
    required this.view,
    required this.books,
    required this.isBusy,
    required this.libraryErrorMessage,
    required this.emptyMessage,
  });

  final ReviewPageContentView view;
  final List<LibraryBook> books;
  final bool isBusy;
  final String libraryErrorMessage;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) => <ReviewPageContentView, Widget>{
    ReviewPageContentView.loading: SliverFillRemaining(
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
    ReviewPageContentView.failure: SliverFillRemaining(
      hasScrollBody: false,
      child: StatusMessage(
        message: libraryErrorMessage,
        onRetry: context.read<LibraryCubit>().load,
      ),
    ),
    ReviewPageContentView.empty: SliverFillRemaining(
      hasScrollBody: false,
      child: StatusMessage(
        message: emptyMessage,
        messageColor: AppColors.warmGray,
      ),
    ),
    ReviewPageContentView.books: SliverPadding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        AppSpacing.medium.value,
        AppSpacing.large.value,
        AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      sliver: SliverList.separated(
        itemCount: books.length,
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.small.value),
        itemBuilder: (context, index) => ReviewBookCard(
          book: books[index],
          isBusy: isBusy,
          onBookSelected: () => context.openBookDetail(books[index].book),
          onEditRating: () =>
              unawaited(ReviewPageActions.editRating(context, books[index])),
          onEditNote: () =>
              unawaited(ReviewPageActions.editNote(context, books[index])),
          onDelete: () =>
              unawaited(ReviewPageActions.delete(context, books[index])),
        ),
      ),
    ),
  }[view]!;
}
