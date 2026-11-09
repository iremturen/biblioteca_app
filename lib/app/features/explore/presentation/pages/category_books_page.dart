part of '../explore_presentation_imports.dart';

class CategoryBooksPage extends StatelessWidget {
  const CategoryBooksPage({super.key, required this.category});

  final ExploreCategory category;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          title: CustomAppBarTitle(text: exploreCategoryTitle(category.id)),

          centerTitle: true,

          leading: const CustomAppBarBackButton(),

          bottom: const CustomAppBarDivider(),
        ),
      ),
      body: Center(
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.medium.value,
                  AppSpacing.small.value,
                  AppSpacing.medium.value,
                  AppSpacing.small.value,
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
                        verticalPadding: AppSpacing.small.value,
                        onChanged: cubit.onCategorySearchChanged,
                        onClear: cubit.clearCategorySearch,
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: CategoryBooksResults(
                  category: category,
                  onBookSelected: context.openBookDetail,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
