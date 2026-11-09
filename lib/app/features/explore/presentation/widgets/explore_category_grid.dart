part of '../explore_presentation_imports.dart';

class ExploreCategoryGrid extends StatelessWidget {
  const ExploreCategoryGrid({super.key, required this.onCategorySelected});

  final ValueChanged<ExploreCategory> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.large.value,
              AppSpacing.medium.value,
              AppSpacing.large.value,
              AppSpacing.small.value,
            ),
            child: CustomText(
              model: CustomTextModel(
                text: AppStrings.exploreCategoriesTitle,
                fontSize: AppFontSize.large.value,
                fontWeight: AppFontWeight.bold.value,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
          sliver: SliverLayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.crossAxisExtent;
              final columns = context.read<ExploreCubit>().categoryColumnCount(
                crossAxisExtent: width,
                viewportWidth: MediaQuery.sizeOf(context).width,
              );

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
                    icon: exploreCategoryIcon(category.id),
                    backgroundColor: AppColors.terracotta,
                    textColor: AppColors.white,
                    onTap: () => onCategorySelected(category),
                  );
                }, childCount: exploreCategories.length),
              );
            },
          ),
        ),
      ],
    );
  }
}
