import 'package:flutter/material.dart';
import 'package:biblioteca/app/features/explore/presentation/constants/explore_layout_constants.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/constants/device_size_constants.dart';
import '../../../../../core/utils/device_size.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../domain/models/explore_category.dart';
import '../constants/explore_categories.dart';
import 'custom_category_card.dart';

class ExploreCategoryGrid extends StatelessWidget {
  const ExploreCategoryGrid({super.key, required this.onCategorySelected});

  final ValueChanged<ExploreCategory> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;
          final columns = width >= DeviceSizeConstants.wideLayoutBreakpoint
              ? ExploreLayoutConstants.wideGridColumnCount
              : width >= DeviceSizeConstants.tabletWidthBreakpoint
              ? ExploreLayoutConstants.tabletGridColumnCount
              : DeviceSize.width(context) <
                    DeviceSizeConstants.compactWidthBreakpoint
              ? ExploreLayoutConstants.compactGridColumnCount
              : ExploreLayoutConstants.phoneGridColumnCount;

          return SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: AppSpacing.medium.value,
              mainAxisSpacing: AppSpacing.medium.value,
              childAspectRatio: AppSizes.exploreCategoryCardAspectRatio,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              final category = exploreCategories[index];
              return CustomCategoryCard(
                title: exploreCategoryTitle(category.id),
                icon: _categoryIcons[category.id]!,
                backgroundColor: AppColors.terracotta,
                textColor: AppColors.white,
                onTap: () => onCategorySelected(category),
              );
            }, childCount: exploreCategories.length),
          );
        },
      ),
    );
  }
}

const _categoryIcons = <String, IconData>{
  'fiction': Icons.auto_stories,
  'nonfiction': Icons.menu_book,
  'self_help': Icons.psychology_alt,
  'classics': Icons.account_balance,
  'mystery': Icons.search,
  'science_fantasy': Icons.rocket_launch,
  'children': Icons.toys,
  'young_adult': Icons.school,
};
