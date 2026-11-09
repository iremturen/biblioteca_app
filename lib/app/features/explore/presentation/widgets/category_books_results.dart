part of '../explore_presentation_imports.dart';

class CategoryBooksResults extends StatelessWidget {
  const CategoryBooksResults({
    super.key,
    required this.category,
    required this.onBookSelected,
  });

  final ExploreCategory category;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExploreCubit, ExploreState>(
      builder: (context, state) {
        final cubit = context.read<ExploreCubit>();
        final query = state.categorySearchQuery;
        final books = cubit.filterCategoryBooks(query);
        void loadMore() => context.read<ExploreCubit>().loadNextCategoryBooks(
          category.subjectKeys,
        );

        return IndexedStack(
          index: cubit.categoryBooksViewIndex(books),
          children: [
            Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.large.value,
                  color: AppColors.primary,
                ),
              ),
            ),
            CategoryBooksGrid(
              books: books,
              footerView: cubit.categoryFooterView,
              onLoadMore: loadMore,
              onScroll: cubit.onCategoryBooksScroll,
              onBookSelected: onBookSelected,
            ),
            EmptyCategorySearchResults(
              view: cubit.emptyCategorySearchView,
              onLoadMore: loadMore,
            ),
            const StatusMessage(message: AppStrings.exploreCategoryBooksEmpty),
            StatusMessage(
              message:
                  state.categoryBooksErrorMessage ??
                  AppStrings.exploreCategoryBooksFailed,
              onRetry: () => cubit.loadCategoryBooks(category.subjectKeys),
            ),
          ],
        );
      },
    );
  }
}
