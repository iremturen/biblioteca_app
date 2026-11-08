part of '../library_presentation_imports.dart';

class LibraryOverviewSection extends StatelessWidget {
  const LibraryOverviewSection({
    super.key,
    required this.state,
    required this.onFilterSelected,
    required this.onSearchChanged,
  });

  final LibraryState state;
  final ValueChanged<LibraryFilter> onFilterSelected;
  final ValueChanged<String> onSearchChanged;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.large.value,
      children: [
        LibraryStatsOverview(
          totalBooks: state.books.length,
          readingBooks: state.readingCount,
          finishedBooks: state.finishedCount,
        ),
        HorizontalFilterChips<LibraryFilter>(
          model: HorizontalFilterChipsModel<LibraryFilter>(
            options: LibraryFilter.values,
            selectedOption: state.filter,
            labelBuilder: cubit.filterLabel,
            onSelected: onFilterSelected,
            selectedBackgroundColor: AppColors.terracotta,
            unselectedBackgroundColor: AppColors.white,
            selectedTextColor: AppColors.white,
            unselectedTextColor: AppColors.charcoal,
            selectedBorderColor: AppColors.terracotta,
            unselectedBorderColor: AppColors.borderGray,
            fontSize: AppFontSize.regular,
            chipPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.medium.value,
              vertical: AppSpacing.small.value,
            ),
          ),
        ),
        BlocBuilder<LibraryCubit, LibraryState>(
          builder: (context, state) => CustomSearchBar(
            model: CustomSearchBarModel(
              controller: cubit.searchController,
              focusNode: cubit.searchFocusNode,
              hasFocus: state.searchHasFocus,
              hasText: state.searchHasText,
              hintText: AppStrings.librarySearchHint,
              verticalPadding: AppSpacing.compact.value,
              onChanged: onSearchChanged,
              onClear: cubit.clearSearch,
            ),
          ),
        ),
      ],
    );
  }
}
