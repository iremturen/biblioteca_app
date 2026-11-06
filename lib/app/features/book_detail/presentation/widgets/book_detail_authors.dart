part of '../book_detail_presentation_imports.dart';

class BookDetailAuthors extends StatelessWidget {
  const BookDetailAuthors({
    super.key,
    required this.authors,
    required this.onAuthorSelected,
  });

  final List<AuthorReference> authors;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) => <bool, Widget>{
    true: CustomText(
      model: CustomTextModel(
        text: AppStrings.exploreUnknownAuthor,
        fontSize: AppFontSize.medium.value,
        color: AppColors.warmGray,
      ),
    ),
    false: Wrap(
      spacing: AppSpacing.small.value,
      runSpacing: AppSpacing.small.value,
      children: [
        _authorLabel(
          authors.firstOrNull ?? const AuthorReference(authorId: '', name: ''),
          onSelected: onAuthorSelected,
        ),
        <bool, Widget>{
          true: CustomTextButton(
            model: CustomTextButtonModel(
              text: AppStrings.bookDetailShowAllAuthors,
              onPressed: () => AppBottomSheet.show<void>(
                context,
                title: AppStrings.bookDetailAuthors,
                color: AppColors.mustardGold,
                opacity: AppOpacity.light.value,
                items: [
                  for (final author in authors)
                    AppBottomSheetItem(
                      label: author.name,
                      isChip: author.authorId.isNotEmpty,
                      textColor: AppColors.warmGray,
                      onSelected: <bool, VoidCallback?>{
                        true: null,
                        false: () => onAuthorSelected(author),
                      }[author.authorId.isEmpty],
                    ),
                ],
              ),
              color: AppColors.mustardGold,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
              isCompact: true,
            ),
          ),
          false: const SizedBox.shrink(),
        }[authors.length > 1]!,
      ],
    ),
  }[authors.isEmpty]!;

  Widget _authorLabel(
    AuthorReference author, {
    required ValueChanged<AuthorReference> onSelected,
  }) => <bool, Widget>{
    true: CustomText(
      model: CustomTextModel(
        text: author.name,
        fontSize: AppFontSize.medium.value,
        color: AppColors.warmGray,
      ),
    ),
    false: CustomChip(
      label: author.name,
      backgroundColor: AppColors.mustardGold.withValues(
        alpha: AppOpacity.light.value,
      ),
      textColor: AppColors.mustardGold,
      borderColor: AppColors.mustardGold,
      onTap: () => onSelected(author),
    ),
  }[author.authorId.isEmpty]!;
}
