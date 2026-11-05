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
              CustomText(
                model: CustomTextModel(
                  text: summary.title,
                  maxLines: AppSizes.libraryBookTitleMaxLines,
                  overflow: TextOverflow.ellipsis,
                  fontSize: AppFontSize.medium.value,
                  fontWeight: AppFontWeight.bold.value,
                ),
              ),
              CustomText(
                model: CustomTextModel(
                  text: summary.authorNames.isEmpty
                      ? AppStrings.exploreUnknownAuthor
                      : summary.authorNames.join(', '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  fontSize: AppFontSize.regular.value,
                  color: AppColors.warmGray,
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomChip(
                  label: shelfLabel,
                  backgroundColor: shelfColor.withValues(
                    alpha: AppOpacity.subtle.value,
                  ),
                  textColor: shelfColor,
                  fontSize: AppFontSize.tiny,
                ),
              ),
              if (book.shelf == LibraryShelfStatus.finished)
                LibraryBookFinishedDetails(book: book),
            ],
          ),
        ),
      ],
    );
  }
}
