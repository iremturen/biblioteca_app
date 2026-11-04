import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/status_message.dart';
import '../../domain/models/explore_category.dart';
import '../cubit/category_books_search_cubit.dart';
import '../cubit/explore_cubit.dart';
import 'category_books_grid.dart';
import 'empty_category_search_results.dart';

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
    return BlocBuilder<CategoryBooksSearchCubit, String>(
      builder: (context, query) => BlocBuilder<ExploreCubit, ExploreState>(
        builder: (context, state) {
          final books = _filterBooks(state.categoryBooks, query);
          void loadMore() => context
              .read<ExploreCubit>()
              .loadNextCategoryBooks(category.subjectKeys);

          return switch (state.categoryBooksStatus) {
            ExploreCategoryBooksStatus.initial ||
            ExploreCategoryBooksStatus.loading => Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.large.value,
                  color: AppColors.primary,
                ),
              ),
            ),
            ExploreCategoryBooksStatus.success => books.isEmpty
                ? EmptyCategorySearchResults(
                    query: query,
                    isLoadingMore: state.isLoadingMoreCategoryBooks,
                    hasReachedEnd: state.hasReachedCategoryBooksEnd,
                    loadMoreError: state.categoryBooksLoadMoreError,
                    onLoadMore: loadMore,
                  )
                : CategoryBooksGrid(
                    books: books,
                    isLoadingMore: state.isLoadingMoreCategoryBooks,
                    loadMoreError: state.categoryBooksLoadMoreError,
                    onLoadMore: loadMore,
                    onBookSelected: onBookSelected,
                  ),
            ExploreCategoryBooksStatus.empty => const StatusMessage(
              message: AppStrings.exploreCategoryBooksEmpty,
            ),
            ExploreCategoryBooksStatus.failure => StatusMessage(
              message:
                  state.categoryBooksErrorMessage ??
                  AppStrings.exploreCategoryBooksFailed,
              onRetry: () => context
                  .read<ExploreCubit>()
                  .loadCategoryBooks(category.subjectKeys),
            ),
          };
        },
      ),
    );
  }

  List<BookSummary> _filterBooks(List<BookSummary> books, String query) {
    final normalizedQuery = query.toLowerCase();
    return books
        .where(
          (book) =>
              normalizedQuery.isEmpty ||
              book.title.toLowerCase().contains(normalizedQuery) ||
              book.authorNames.any(
                (author) => author.toLowerCase().contains(normalizedQuery),
              ),
        )
        .toList(growable: false);
  }
}
