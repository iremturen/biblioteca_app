import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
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
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.large.value)),
        SliverToBoxAdapter(
          child: ExploreTrendingSection(onBookSelected: onBookSelected),
        ),
        SliverToBoxAdapter(
          child: _sectionTitle(AppStrings.explorePopularAuthorsTitle),
        ),
        SliverToBoxAdapter(
          child: ExplorePopularAuthors(onAuthorSelected: onAuthorSelected),
        ),
        SliverToBoxAdapter(
          child: _sectionTitle(
            AppStrings.exploreCategoriesTitle,
            top: AppSpacing.medium.value,
          ),
        ),
        ExploreCategoryGrid(onCategorySelected: onCategorySelected),
        SliverToBoxAdapter(child: SizedBox(height: bottomPadding)),
      ],
    );
  }

  Widget _sectionTitle(String text, {double? top}) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        top ?? AppSpacing.small.value,
        AppSpacing.large.value,
        AppSpacing.small.value,
      ),
      child: CustomText(
        model: CustomTextModel(
          text: text,
          fontSize: AppFontSize.large.value,
          fontWeight: AppFontWeight.bold.value,
        ),
      ),
    );
  }
}
