part of '../review_presentation_imports.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, libraryState) => BlocBuilder<ReviewCubit, ReviewState>(
      builder: (context, reviewState) {
        final cubit = context.read<ReviewCubit>();
        final books = cubit.filterReviewBooks(
          libraryState.books,
          reviewState.searchQuery,
        );
        final errorMessage =
            reviewState.errorMessage ?? libraryState.errorMessage;
        return CustomScaffold(
          constrainBody: true,
          backgroundColor: AppColors.background,
          appBar: const CustomAppBar(
            model: CustomAppBarModel(
              title: CustomAppBarTitle(text: AppStrings.reviewTitle),

              centerTitle: true,

              bottom: CustomAppBarDivider(),
            ),
          ),
          body: ReviewPageBody(
            libraryState: libraryState,
            reviewState: reviewState,
            books: books,
            contentView: cubit.reviewPageContentView(
              libraryStatus: libraryState.status,
              libraryBooks: libraryState.books,
              filteredBooks: books,
            ),
            errorView: cubit.reviewErrorView(errorMessage, books),
            errorMessage: errorMessage ?? '',
            emptyMessage: cubit.reviewEmptyMessage(reviewState.searchQuery),
          ),
        );
      },
    ),
  );
}
