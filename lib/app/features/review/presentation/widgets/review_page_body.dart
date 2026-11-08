part of '../review_presentation_imports.dart';

class ReviewPageBody extends StatelessWidget {
  const ReviewPageBody({
    super.key,
    required this.libraryState,
    required this.reviewState,
    required this.books,
    required this.contentView,
    required this.errorView,
    required this.errorMessage,
    required this.emptyMessage,
  });

  final LibraryState libraryState;
  final ReviewState reviewState;
  final List<LibraryBook> books;
  final ReviewPageContentView contentView;
  final ReviewErrorView errorView;
  final String errorMessage;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final reviewCubit = context.read<ReviewCubit>();
    final libraryCubit = context.read<LibraryCubit>();
    return SafeArea(
      top: false,
      bottom: false,
      child: RefreshIndicator(
        onRefresh: libraryCubit.load,
        color: AppColors.primary,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: ReviewSearchField(cubit: reviewCubit)),
            SliverToBoxAdapter(
              child: ReviewErrorBanner(view: errorView, message: errorMessage),
            ),
            ReviewPageResults(
              view: contentView,
              books: books,
              isBusy: libraryState.isMutating || reviewState.isSaving,
              libraryErrorMessage:
                  libraryState.errorMessage ?? AppStrings.libraryLoadFailed,
              emptyMessage: emptyMessage,
            ),
          ],
        ),
      ),
    );
  }
}
