import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_search_bar.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/explore_category.dart';
import '../constants/explore_categories.dart';
import '../cubit/explore_cubit.dart';
import '../widgets/category_books_sheet.dart';
import '../widgets/explore_discovery_content.dart';
import '../widgets/explore_search_results.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(
          title: AppStrings.navExplore,
          centerTitle: true,
          showDivider: true,
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.large.value,
                AppSpacing.medium.value,
                AppSpacing.large.value,
                AppSpacing.medium.value,
              ),
              child: CustomSearchBar(
                onChanged: context.read<ExploreCubit>().onSearchChanged,
              ),
            ),
            Expanded(
              child: BlocBuilder<ExploreCubit, ExploreState>(
                builder: (context, state) {
                  if (state.searchQuery.isNotEmpty) {
                    return ExploreSearchResults(
                      key: ValueKey(state.searchQuery),
                      state: state,
                      onRetry: context.read<ExploreCubit>().retrySearch,
                      onRetryNextPage: context
                          .read<ExploreCubit>()
                          .loadNextSearchPage,
                      onBookSelected: (book) => _openBookDetail(context, book),
                    );
                  }
                  return ExploreDiscoveryContent(
                    onCategorySelected: (category) =>
                        _openCategory(context, category),
                    onBookSelected: (book) => _openBookDetail(context, book),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openBookDetail(BuildContext context, BookSummary book) {
    context.pushNamed<void>(
      AppRoutes.bookDetailName,
      pathParameters: {'workId': book.workId},
      extra: book,
    );
  }

  void _openCategory(BuildContext context, ExploreCategory category) {
    final cubit = context.read<ExploreCubit>();
    unawaited(cubit.loadCategoryBooks(category.subjectKeys));
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => CategoryBooksSheet(
        title: exploreCategoryTitle(category.id),
        subjectKeys: category.subjectKeys,
        onBookSelected: (book) {
          Navigator.of(sheetContext).pop();
          _openBookDetail(context, book);
        },
      ),
    );
  }
}
