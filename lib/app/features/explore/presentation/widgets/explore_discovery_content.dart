import 'package:flutter/material.dart';

import '../../../author_detail/domain/models/author_reference.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/explore_category.dart';
import 'explore_category_grid.dart';
import 'explore_popular_authors.dart';
import 'explore_trending_section.dart';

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
