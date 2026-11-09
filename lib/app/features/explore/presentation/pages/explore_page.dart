part of '../explore_presentation_imports.dart';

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

          title: CustomText(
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
                  model: CustomSearchBarModel(
                    controller: cubit.searchController,
                    focusNode: cubit.searchFocusNode,
                    hasFocus: state.searchHasFocus,
                    hasText: state.searchHasText,
                    verticalPadding: AppSpacing.compact.value,
                    onChanged: cubit.onSearchChanged,
                    onClear: cubit.clearSearch,
                  ),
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
