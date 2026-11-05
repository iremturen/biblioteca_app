part of '../book_detail_presentation_imports.dart';

class BookDetailHeader extends StatelessWidget {
  const BookDetailHeader({
    super.key,
    required this.title,
    required this.authors,
    required this.onAuthorSelected,
    required this.coverUrl,
    required this.firstPublishDate,
  });

  final String title;
  final List<AuthorReference> authors;
  final ValueChanged<AuthorReference> onAuthorSelected;
  final String? coverUrl;
  final String? firstPublishDate;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact =
            constraints.maxWidth < DeviceSizeConstants.compactWidthBreakpoint;
        final coverWidth = isCompact
            ? BookDetailLayoutConstants.compactCoverWidth
            : AppSizes.bookDetailCoverWidth;
        final coverHeight = isCompact
            ? BookDetailLayoutConstants.compactCoverHeight
            : AppSizes.bookDetailCoverHeight;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: isCompact ? AppSpacing.small.value : AppSpacing.large.value,
          children: [
            BookCover(
              imageUrl: coverUrl,
              width: coverWidth,
              height: coverHeight,
              borderRadius: AppBorderRadius.medium.value,
              iconSize: AppSizes.bookCoverPlaceholderIconSize,
              boxShadow: [
                BoxShadow(
                  color: AppColors.coverShadow,
                  blurRadius: AppSpacing.medium.value,
                  offset: Offset(0, AppSpacing.small.value),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: AppSpacing.small.value),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.small.value,
                  children: [
                    CustomText(
                      model: CustomTextModel(
                        text: title,
                        fontSize: AppFontSize.large.value,
                        fontWeight: AppFontWeight.bold.value,
                        maxLines: AppSizes.bookDetailTitleMaxLines,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    BookDetailAuthors(
                      authors: authors,
                      onAuthorSelected: onAuthorSelected,
                    ),
                    if (firstPublishDate != null)
                      CustomChip(
                        label:
                            '${AppStrings.bookDetailPublished} · $firstPublishDate',
                        backgroundColor: AppColors.softSage,
                        textColor: AppColors.primary,
                        borderColor: AppColors.primary,
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
