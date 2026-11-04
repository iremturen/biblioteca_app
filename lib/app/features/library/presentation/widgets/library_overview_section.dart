import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_search_bar.dart';
import '../../../../common/widgets/horizontal_filter_chips.dart';
import '../cubit/library_cubit.dart';
import 'library_stats_overview.dart';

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
