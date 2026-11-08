import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/navigation/author_navigation.dart';
import '../../../../common/navigation/book_navigation.dart';
import '../../../../common/navigation/explore_navigation.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_search_bar.dart';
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
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.large.value,
              AppSpacing.medium.value,
              AppSpacing.large.value,
              AppSpacing.medium.value,
            ),
            child: BlocBuilder<ExploreCubit, ExploreState>(
              builder: (context, state) {
                final cubit = context.read<ExploreCubit>();
                return CustomSearchBar(
                  controller: cubit.searchController,
                  focusNode: cubit.searchFocusNode,
                  hasFocus: state.searchHasFocus,
                  hasText: state.searchHasText,
                  verticalPadding: AppSpacing.compact.value,
                  onChanged: cubit.onSearchChanged,
                  onClear: cubit.clearSearch,
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<ExploreCubit, ExploreState>(
              builder: (context, state) {
                final cubit = context.read<ExploreCubit>();
                final content = <ExploreMainContentView, Widget>{
                  ExploreMainContentView.discovery: ExploreDiscoveryContent(
                    onCategorySelected: context.openExploreCategory,
                    onBookSelected: context.openBookDetail,
                    onAuthorSelected: context.openAuthorDetail,
                  ),
                  ExploreMainContentView.search: ExploreSearchResults(
                    key: ValueKey(state.searchQuery),
                    state: state,
                    onRetry: cubit.retrySearch,
                    onLoadMore: cubit.loadNextSearchPage,
                    onBookSelected: context.openBookDetail,
                  ),
                };
                return content[cubit.mainContentView]!;
              },
            ),
          ),
        ],
      ),
    );
  }
}
