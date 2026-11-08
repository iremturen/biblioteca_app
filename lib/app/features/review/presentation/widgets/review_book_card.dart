part of '../review_presentation_imports.dart';

class ReviewBookCard extends StatelessWidget {
  const ReviewBookCard({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onBookSelected,
    required this.onEditNote,
    required this.onEditRating,
    required this.onDelete,
  });

  final LibraryBook book;
  final bool isBusy;
  final VoidCallback onBookSelected;
  final VoidCallback onEditNote;
  final VoidCallback onEditRating;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    elevation: AppSizes.reviewCardElevation,
    shadowColor: AppColors.charcoal.withValues(alpha: AppOpacity.subtle.value),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
      side: BorderSide(
        color: AppColors.borderGray.withValues(alpha: AppOpacity.strong.value),
      ),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: EdgeInsets.all(AppSpacing.small.value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: AppSpacing.small.value,
        children: [
          BookCover(
            imageUrl: book.book.coverUrl,
            width: AppSizes.reviewCoverWidth,
            height: AppSizes.reviewCoverHeight,
            borderRadius: AppBorderRadius.small.value,
            icon: CupertinoIcons.book,
            iconColor: AppColors.primary,
            backgroundColor: AppColors.softSage,
            onTap: onBookSelected,
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.tiny.value,
              children: [
                BookTitleAuthors(
                  book: book.book,
                  titleMaxLines: 1,
                  spacing: AppSpacing.tiny.value,
                  titleStyle:
                      Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.charcoal,
                        fontWeight: AppFontWeight.bold.value,
                      ) ??
                      TextStyle(
                        color: AppColors.charcoal,
                        fontWeight: AppFontWeight.bold.value,
                      ),
                  authorStyle:
                      Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmGray,
                      ) ??
                      const TextStyle(color: AppColors.warmGray),
                  onTitleTap: onBookSelected,
                ),
                ReviewBookRating(book: book),
                ReviewBookNote(book: book),
              ],
            ),
          ),
          ReviewBookActions(
            book: book,
            isBusy: isBusy,
            onEditNote: onEditNote,
            onEditRating: onEditRating,
            onDelete: onDelete,
          ),
        ],
      ),
    ),
  );
}
