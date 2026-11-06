part of '../book_detail_presentation_imports.dart';

class MoreBooksByAuthorButton extends StatelessWidget {
  const MoreBooksByAuthorButton({
    super.key,
    required this.authors,
    required this.onAuthorSelected,
  });

  final List<AuthorReference> authors;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    final linkedAuthors = authors
        .where((author) => author.authorId.isNotEmpty)
        .toList(growable: false);
    return <bool, Widget>{
      true: const SizedBox.shrink(),
      false: Wrap(
        spacing: AppSpacing.small.value,
        runSpacing: AppSpacing.tiny.value,
        children: [
          for (final author in linkedAuthors.take(2))
            CustomChip(
              label: '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
              backgroundColor: AppColors.mustardGold.withValues(
                alpha: AppOpacity.light.value,
              ),
              textColor: AppColors.mustardGold,
              borderColor: AppColors.mustardGold,
              trailingIcon: Icons.arrow_forward_rounded,
              fontSize: AppFontSize.regular,
              onTap: () => onAuthorSelected(author),
            ),
          <bool, Widget>{
            true: CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.bookDetailShowAllMoreByAuthors,
                onPressed: () => AppBottomSheet.show<void>(
                  context,
                  title: AppStrings.bookDetailAllMoreByAuthorsTitle,
                  titleStyle: Theme.of(context).textTheme.titleLarge,
                  color: AppColors.mustardGold,
                  opacity: AppOpacity.light.value,
                  items: [
                    for (final author in linkedAuthors)
                      AppBottomSheetItem(
                        label:
                            '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
                        onSelected: () => onAuthorSelected(author),
                        trailingIcon: Icons.arrow_forward_rounded,
                      ),
                  ],
                ),
                color: AppColors.mustardGold,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.small.value,
                ),
                isCompact: true,
              ),
            ),
            false: const SizedBox.shrink(),
          }[linkedAuthors.length > 2]!,
        ],
      ),
    }[linkedAuthors.isEmpty]!;
  }
}
