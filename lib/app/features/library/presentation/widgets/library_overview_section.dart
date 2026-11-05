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
          options: LibraryFilter.values,
          selectedOption: state.filter,
          labelBuilder: _filterLabel,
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
        CustomSearchBar(
          hintText: AppStrings.librarySearchHint,
          verticalPadding: AppSpacing.compact.value,
          onChanged: onSearchChanged,
        ),
      ],
    );
  }

  String _filterLabel(LibraryFilter filter) => switch (filter) {
    LibraryFilter.all => AppStrings.libraryFilterAll,
    LibraryFilter.wantToRead => AppStrings.libraryFilterWantToRead,
    LibraryFilter.reading => AppStrings.libraryFilterReading,
    LibraryFilter.finished => AppStrings.libraryFilterFinished,
  };
}
