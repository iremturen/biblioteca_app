import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import 'library_stats_card.dart';

class LibraryStatsOverview extends StatelessWidget {
  const LibraryStatsOverview({
    super.key,
    required this.totalBooks,
    required this.readingBooks,
    required this.finishedBooks,
  });

  final int totalBooks;
  final int readingBooks;
  final int finishedBooks;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.small.value,
    children: [
      LibraryStatsCard(
        label: AppStrings.libraryTotalBooks,
        value: totalBooks,
        accentColor: AppColors.primary,
      ),
      LibraryStatsCard(
        label: AppStrings.libraryReading,
        value: readingBooks,
        accentColor: AppColors.terracotta,
      ),
      LibraryStatsCard(
        label: AppStrings.libraryFinished,
        value: finishedBooks,
        accentColor: AppColors.mustardGold,
      ),
    ],
  );
}
