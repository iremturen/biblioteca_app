import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_search_bar.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/explore_category.dart';
import '../cubit/explore_cubit.dart';
import '../widgets/explore_discovery_content.dart';
import '../widgets/explore_search_results.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScaffold(
      constrainBody: true,
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          backgroundColor: theme.colorScheme.primary,
          centerTitle: true,
          titleWidget: CustomText(
            model: CustomTextModel(
              text: AppStrings.appTitle,
              fontSize: AppFontSize.extraLarge.value,
              color: theme.colorScheme.surface,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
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
                verticalPadding: AppSpacing.compact.value,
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
                    onAuthorSelected: (author) =>
                        _openAuthorDetail(context, author),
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

  void _openAuthorDetail(BuildContext context, AuthorReference author) {
    context.pushNamed<void>(
      AppRoutes.authorDetailName,
      pathParameters: {'authorId': author.authorId},
      extra: author,
    );
  }

  void _openCategory(BuildContext context, ExploreCategory category) {
    context.pushNamed<void>(
      AppRoutes.exploreCategoryBooksName,
      pathParameters: {'categoryId': category.id},
    );
  }
}
