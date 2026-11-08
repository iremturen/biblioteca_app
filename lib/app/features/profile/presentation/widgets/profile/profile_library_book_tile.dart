part of '../../profile_presentation_imports.dart';

class ProfileLibraryBookTile extends StatelessWidget {
  const ProfileLibraryBookTile({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final summary = book.book;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.small.value,
      children: [
        Expanded(
          child: BookCover(
            imageUrl: summary.coverUrl,
            width: double.infinity,
            borderRadius: AppBorderRadius.medium.value,
            boxShadow: const [
              BoxShadow(
                color: AppColors.coverShadow,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
            onTap: () => context.openBookDetail(summary),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.tiny.value,
          children: [
            CustomText(
              model: CustomTextModel(
                text: summary.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontSize: AppFontSize.small.value,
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
                fontSize: AppFontSize.tiny.value,
                color: AppColors.warmGray,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
