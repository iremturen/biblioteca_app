part of '../library_presentation_imports.dart';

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
