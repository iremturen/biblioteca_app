part of '../common_widgets_imports.dart';

class BookReviewCardBookInfo extends StatelessWidget {
  const BookReviewCardBookInfo({super.key, required this.data});

  final BookReviewCardData data;

  @override
  Widget build(BuildContext context) {
    final summary = data.book.book;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: AppSpacing.compact.value,
      children: [
        BookCover(
          imageUrl: summary.coverUrl,
          width: AppSizes.reviewCoverWidth,
          height: AppSizes.reviewCoverHeight,
          borderRadius: AppBorderRadius.small.value,
          boxShadow: const [
            BoxShadow(
              color: AppColors.coverShadow,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
          onTap: () => context.openBookDetail(summary),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.tiny.value,
            children: [
              CustomText(
                model: CustomTextModel(
                  text: summary.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  fontSize: AppFontSize.medium.value,
                  fontWeight: AppFontWeight.bold.value,
                ),
              ),
              CustomText(
                model: CustomTextModel(
                  text: data.authorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  fontSize: AppFontSize.regular.value,
                  color: AppColors.warmGray,
                ),
              ),
              Row(children: data.stars),
            ],
          ),
        ),
      ],
    );
  }
}
