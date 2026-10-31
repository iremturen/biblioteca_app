import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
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
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      spacing: AppSpacing.small.value,
      children: [
        for (final filter in LibraryFilter.values)
          CustomChip(
            label: switch (filter) {
              LibraryFilter.all => AppStrings.libraryFilterAll,
              LibraryFilter.wantToRead => AppStrings.libraryFilterWantToRead,
              LibraryFilter.reading => AppStrings.libraryFilterReading,
              LibraryFilter.finished => AppStrings.libraryFilterFinished,
            },
            backgroundColor: selectedFilter == filter
                ? AppColors.terracotta
                : AppColors.white,
            textColor: selectedFilter == filter
                ? AppColors.white
                : AppColors.charcoal,
            borderColor: selectedFilter == filter
                ? AppColors.terracotta
                : AppColors.borderGray,
            fontSize: AppFontSize.regular,
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.medium.value,
              vertical: AppSpacing.small.value,
            ),
            onTap: () => onFilterSelected(filter),
          ),
      ],
    ),
  );
}
