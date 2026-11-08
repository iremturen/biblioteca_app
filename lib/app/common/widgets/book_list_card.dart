part of 'common_widgets_imports.dart';

/// Kitap özetini listede kapak, başlık ve yazarla gösterir.
class BookListCard extends StatelessWidget {
  final BookSummary book;
  final BookCardPresentation presentation;
  final VoidCallback onTap;

  const BookListCard({
    super.key,
    required this.book,
    required this.presentation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.tiny.value),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.small.value),
          child: Row(
            spacing: AppSpacing.medium.value,
            children: [
              BookCover(
                imageUrl: book.coverUrl,
                width: AppSizes.bookListCoverWidth,
                height: AppSizes.bookListCoverHeight,
                borderRadius: AppBorderRadius.small.value,
                placeholderBorderColor: AppColors.borderGray,
                showLoadingIndicator: true,
                loadingSize: AppLoadingSize.small.value,
              ),
              Expanded(
                child: Column(
                  spacing: AppSpacing.tiny.value,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      model: CustomTextModel(
                        text: book.title,
                        maxLines: AppSizes.bookListTitleMaxLines,
                        overflow: TextOverflow.ellipsis,
                        fontSize: AppFontSize.medium.value,
                        fontWeight: AppFontWeight.bold.value,
                      ),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: presentation.details.length,
                      itemBuilder: (context, index) {
                        final detail = presentation.details[index];
                        return CustomText(
                          model: CustomTextModel(
                            text: detail.text,
                            maxLines: detail.maxLines,
                            overflow: TextOverflow.ellipsis,
                            fontSize: detail.fontSize,
                            color: AppColors.warmGray,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
