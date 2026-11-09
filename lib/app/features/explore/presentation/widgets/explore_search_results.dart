part of '../explore_presentation_imports.dart';

class ExploreSearchResults extends StatelessWidget {
  const ExploreSearchResults({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onLoadMore,
    required this.onBookSelected,
  });

  final ExploreState state;
  final VoidCallback onRetry;
  final VoidCallback onLoadMore;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ExploreCubit>();
    return IndexedStack(
      index: cubit.searchViewIndex,
      children: [
        _message(AppStrings.exploreSearchMinCharacters),
        _loading(context),
        _message(AppStrings.exploreSearchEmpty),
        _message(
          state.searchErrorMessage ?? AppStrings.exploreSearchFailed,
          onRetry: onRetry,
        ),
        _results(context),
      ],
    );
  }

  Widget _results(BuildContext context) {
    final scrollController = context
        .read<ExploreCubit>()
        .searchResultsScrollController;
    final cubit = context.read<ExploreCubit>();
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: cubit.onSearchResultsScroll,
          child: ListView.builder(
            controller: scrollController,
            padding: EdgeInsets.only(
              left: AppSpacing.medium.value,
              right: AppSpacing.medium.value,
              bottom:
                  AppSizes.navBarContentClearance +
                  MediaQuery.viewPaddingOf(context).bottom,
            ),
            itemCount:
                state.searchBooks.length +
                (cubit.hasSearchResultsFooter ? 1 : 0),
            itemBuilder: (context, index) {
              final rowView = <ExploreSearchRowView, Widget Function()>{
                ExploreSearchRowView.book: () {
                  final book = state.searchBooks[index];
                  return BookListCard(
                    book: book,
                    presentation: cubit.bookListCardPresentation(book),
                    onTap: () => onBookSelected(book),
                  );
                },
                ExploreSearchRowView.loading: () =>
                    _loading(context, compact: true),
                ExploreSearchRowView.retry: () => Center(
                  child: CustomTextButton(
                    model: CustomTextButtonModel(
                      text: AppStrings.profileRetry,
                      onPressed: onLoadMore,
                      fontSize: AppFontSize.small.value,
                    ),
                  ),
                ),
              };
              return rowView[cubit.searchResultRowView(index)]!();
            },
          ),
        ),
        Positioned(
          right: AppSpacing.large.value,
          bottom:
              AppSizes.navBarContentClearance +
              MediaQuery.viewPaddingOf(context).bottom,
          child: ScrollToTopButton(onPressed: cubit.scrollSearchResultsToTop),
        ),
      ],
    );
  }

  Widget _loading(BuildContext context, {bool compact = false}) {
    final size = compact
        ? AppLoadingSize.small.value
        : AppLoadingSize.medium.value;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: CustomLoading(
          model: CustomLoadingModel(size: size, color: AppColors.primary),
        ),
      ),
    );
  }

  Widget _message(String message, {VoidCallback? onRetry}) {
    return StatusMessage(
      message: message,
      onRetry: onRetry,
      messageColor: AppColors.warmGray,
    );
  }
}
