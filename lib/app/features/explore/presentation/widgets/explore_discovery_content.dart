part of '../explore_presentation_imports.dart';

class ExploreDiscoveryContent extends StatelessWidget {
  const ExploreDiscoveryContent({
    super.key,
    required this.onCategorySelected,
    required this.onBookSelected,
    required this.onAuthorSelected,
  });

  final ValueChanged<ExploreCategory> onCategorySelected;
  final ValueChanged<BookSummary> onBookSelected;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    final bottomPadding =
        AppSizes.navBarContentClearance +
        MediaQuery.viewPaddingOf(context).bottom;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: ExploreTrendingSection(onBookSelected: onBookSelected),
        ),
        SliverToBoxAdapter(
          child: ExplorePopularAuthors(onAuthorSelected: onAuthorSelected),
        ),
        ExploreCategoryGrid(onCategorySelected: onCategorySelected),
        SliverToBoxAdapter(child: SizedBox(height: bottomPadding)),
      ],
    );
  }
}
