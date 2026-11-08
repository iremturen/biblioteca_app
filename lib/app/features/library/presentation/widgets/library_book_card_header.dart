part of '../library_presentation_imports.dart';

class LibraryBookCardHeader extends StatelessWidget {
  const LibraryBookCardHeader({
    super.key,
    required this.book,
    required this.shelfLabel,
    required this.shelfColor,
    required this.onBookSelected,
  });

  final LibraryBook book;
  final String shelfLabel;
  final Color shelfColor;
  final VoidCallback onBookSelected;

  @override
  Widget build(BuildContext context) {
    final summary = book.book;
    final cubit = context.read<LibraryCubit>();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: AppSpacing.small.value,
      children: [
        BookCover(
          imageUrl: summary.coverUrl,
          width: AppSizes.libraryListCoverWidth,
          height: AppSizes.libraryListCoverHeight,
          borderRadius: AppBorderRadius.medium.value,
          iconSize: AppSizes.bookCoverPlaceholderIconSize,
          placeholderBorderColor: AppColors.borderGray,
          onTap: onBookSelected,
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.small.value,
            children: [
              BookTitleAuthors(
                book: summary,
                titleMaxLines: AppSizes.libraryBookTitleMaxLines,
                spacing: AppSpacing.small.value,
                titleStyle: TextStyle(
                  fontSize: AppFontSize.medium.value,
                  fontWeight: AppFontWeight.bold.value,
                  color: AppColors.charcoal,
                ),
                authorStyle: TextStyle(
                  fontSize: AppFontSize.regular.value,
                  color: AppColors.warmGray,
                ),
                onTitleTap: onBookSelected,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomChip(
                  model: CustomChipModel(
                    label: shelfLabel,
                    backgroundColor: shelfColor.withValues(
                      alpha: AppOpacity.subtle.value,
                    ),
                    textColor: shelfColor,
                    fontSize: AppFontSize.tiny,
                  ),
                ),
              ),
              ...<LibraryFinishedDetailsView, List<Widget>>{
                LibraryFinishedDetailsView.hidden: const [],
                LibraryFinishedDetailsView.visible: [
                  LibraryBookFinishedDetails(book: book),
                ],
              }[cubit.finishedDetailsView(book)]!,
            ],
          ),
        ),
      ],
    );
  }
}
