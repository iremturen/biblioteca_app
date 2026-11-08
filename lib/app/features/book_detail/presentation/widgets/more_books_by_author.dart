part of '../book_detail_presentation_imports.dart';

class MoreBooksByAuthorButton extends StatelessWidget {
  const MoreBooksByAuthorButton({super.key, required this.onAuthorSelected});

  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookDetailCubit>();
    final views = <bool, Widget>{
      false: const SizedBox.shrink(),
      true: Wrap(
        spacing: AppSpacing.small.value,
        runSpacing: AppSpacing.tiny.value,
        children: [
          ...cubit.linkedAuthors
              .take(2)
              .map(
                (author) => CustomChip(
                  model: CustomChipModel(
                    label:
                        '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
                    backgroundColor: AppColors.mustardGold.withValues(
                      alpha: AppOpacity.light.value,
                    ),
                    textColor: AppColors.mustardGold,
                    borderColor: AppColors.mustardGold,
                    trailingIcon: Icons.arrow_forward_rounded,
                    fontSize: AppFontSize.regular,
                    onTap: () => onAuthorSelected(author),
                  ),
                ),
              ),
          ...<bool, List<Widget>>{
            false: const [],
            true: [
              CustomTextButton(
                model: CustomTextButtonModel(
                  text: AppStrings.bookDetailShowAllMoreByAuthors,
                  onPressed: () => AppBottomSheet.show<void>(
                    context,
                    title: AppStrings.bookDetailAllMoreByAuthorsTitle,
                    titleStyle: Theme.of(context).textTheme.titleLarge,
                    color: AppColors.mustardGold,
                    opacity: AppOpacity.light.value,
                    items: cubit.linkedAuthors
                        .map(
                          (author) => AppBottomSheetItem(
                            label:
                                '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
                            onSelected: () => onAuthorSelected(author),
                            trailingIcon: Icons.arrow_forward_rounded,
                          ),
                        )
                        .toList(growable: false),
                  ),
                  color: AppColors.mustardGold,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.small.value,
                  ),
                  isCompact: true,
                ),
              ),
            ],
          }[cubit.hasMoreLinkedAuthors]!,
        ],
      ),
    };
    return views[cubit.hasLinkedAuthors]!;
  }
}
