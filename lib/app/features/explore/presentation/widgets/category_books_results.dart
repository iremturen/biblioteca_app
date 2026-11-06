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
          final cubit = context.read<ExploreCubit>();
          final books = state.filteredCategoryBooks(query);
          void loadMore() => cubit.loadNextCategoryBooks(category.subjectKeys);

          return <ExploreCategoryResultsView, Widget>{
            ExploreCategoryResultsView.loading: Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.large.value,
                  color: AppColors.primary,
                ),
              ),
            ),
            ExploreCategoryResultsView.noMatches: EmptyCategorySearchResults(
              view: state.emptyCategorySearchView(query),
              onLoadMore: loadMore,
            ),
            ExploreCategoryResultsView.grid: CategoryBooksGrid(
              books: books,
              tailView: state.categoryTailView,
              onLoadMore: loadMore,
              onScroll: (notification) =>
                  cubit.onCategoryScroll(notification, category.subjectKeys),
              onBookSelected: onBookSelected,
            ),
            ExploreCategoryResultsView.empty: const StatusMessage(
              message: AppStrings.exploreCategoryBooksEmpty,
            ),
            ExploreCategoryResultsView.failure: StatusMessage(
              message:
                  state.categoryBooksErrorMessage ??
                  AppStrings.exploreCategoryBooksFailed,
              onRetry: () => context.read<ExploreCubit>().loadCategoryBooks(
                category.subjectKeys,
              ),
            ),
          }[state.categoryResultsView(query)]!;
        },
      ),
    );
  }
}
