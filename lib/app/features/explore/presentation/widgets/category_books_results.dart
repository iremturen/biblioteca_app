import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import '../../domain/models/explore_category.dart';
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
