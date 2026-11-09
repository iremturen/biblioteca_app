part of '../explore_presentation_imports.dart';

class CategoryBooksGrid extends StatelessWidget {
  const CategoryBooksGrid({
    super.key,
    required this.books,
    required this.footerView,
    required this.onLoadMore,
    required this.onScroll,
    required this.onBookSelected,
  });

  final List<BookSummary> books;
  final ExploreCategoryFooterView footerView;
  final VoidCallback onLoadMore;
  final bool Function(ScrollNotification) onScroll;
  final ValueChanged<BookSummary> onBookSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final columns = context
                  .read<ExploreCubit>()
                  .categoryBooksColumnCount(constraints.maxWidth);
              return NotificationListener<ScrollNotification>(
                onNotification: onScroll,
                child: GridView.builder(
                  padding: EdgeInsets.all(AppSpacing.medium.value),
                  itemCount: books.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: AppSpacing.small.value,
                    mainAxisSpacing: AppSpacing.small.value,
                    childAspectRatio:
                        AppSizes.exploreCategoryBookGridAspectRatio,
                  ),
                  itemBuilder: (context, index) => BookGridCard(
                    book: books[index],
                    presentation: context
                        .read<ExploreCubit>()
                        .bookGridCardPresentation(
                          books[index],
                          firstAuthorOnly: true,
                        ),
                    onTap: () => onBookSelected(books[index]),
                    coverAspectRatio:
                        AppSizes.exploreCategoryBookCoverAspectRatio,
                    coverBorderRadius: AppBorderRadius.small.value,
                    cardBorderRadius: AppBorderRadius.medium.value,
                    titleMaxLines: AppSizes.exploreCategoryBookTitleMaxLines,
                    showCoverLoadingIndicator: false,
                    hasSurface: true,
                    contentPadding: EdgeInsets.all(AppSpacing.small.value),
                  ),
                ),
              );
            },
          ),
        ),
        <ExploreCategoryFooterView, Widget>{
          ExploreCategoryFooterView.none: const SizedBox.shrink(),
          ExploreCategoryFooterView.loading: Padding(
            padding: EdgeInsets.all(AppSpacing.small.value),
            child: Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          ExploreCategoryFooterView.retry: CustomTextButton(
            model: CustomTextButtonModel(
              text: AppStrings.profileRetry,
              onPressed: onLoadMore,
            ),
          ),
        }[footerView]!,
      ],
    );
  }
}
