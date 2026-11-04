import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/horizontal_filter_chips.dart';
import '../cubit/library_state.dart';

class LibraryFilterBar extends StatelessWidget {
  const LibraryFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  final LibraryFilter selectedFilter;
  final ValueChanged<LibraryFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) => HorizontalFilterChips<LibraryFilter>(
    options: LibraryFilter.values,
    selectedOption: selectedFilter,
    labelBuilder: (filter) => switch (filter) {
      LibraryFilter.all => AppStrings.libraryFilterAll,
      LibraryFilter.wantToRead => AppStrings.libraryFilterWantToRead,
      LibraryFilter.reading => AppStrings.libraryFilterReading,
      LibraryFilter.finished => AppStrings.libraryFilterFinished,
    },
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
  );
}
