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
  Widget build(BuildContext context) {
    final cubit = context.read<BookDetailCubit>();
    final views = <BookDetailAuthorsView, Widget Function()>{
      BookDetailAuthorsView.unknown: () => CustomText(
        model: CustomTextModel(
          text: AppStrings.exploreUnknownAuthor,
          fontSize: AppFontSize.medium.value,
          color: AppColors.warmGray,
        ),
      ),
      BookDetailAuthorsView.list: () => Wrap(
        spacing: AppSpacing.small.value,
        runSpacing: AppSpacing.small.value,
        children: [
          _authorLabel(
            authors.first,
            cubit: cubit,
            onSelected: onAuthorSelected,
          ),
          ...<bool, List<Widget>>{
            false: const [],
            true: [
              CustomTextButton(
                model: CustomTextButtonModel(
                  text: AppStrings.bookDetailShowAllAuthors,
                  onPressed: () => AppBottomSheet.show<void>(
                    context,
                    title: AppStrings.bookDetailAuthors,
                    color: AppColors.mustardGold,
                    opacity: AppOpacity.light.value,
                    items: authors
                        .map(
                          (author) => AppBottomSheetItem(
                            label: author.name,
                            isChip: author.authorId.isNotEmpty,
                            textColor: AppColors.warmGray,
                            onSelected: cubit.authorSelectionAction(
                              author,
                              onAuthorSelected,
                            ),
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
          }[cubit.hasMultipleAuthors]!,
        ],
      ),
    };
    return views[cubit.authorsView]!();
  }

  Widget _authorLabel(
    AuthorReference author, {
    required BookDetailCubit cubit,
    required ValueChanged<AuthorReference> onSelected,
  }) {
    final labels = <BookDetailAuthorLabelView, Widget Function()>{
      BookDetailAuthorLabelView.plain: () => CustomText(
        model: CustomTextModel(
          text: author.name,
          fontSize: AppFontSize.medium.value,
          color: AppColors.warmGray,
        ),
      ),
      BookDetailAuthorLabelView.linked: () => CustomChip(
        model: CustomChipModel(
          label: author.name,
          backgroundColor: AppColors.mustardGold.withValues(
            alpha: AppOpacity.light.value,
          ),
          textColor: AppColors.mustardGold,
          borderColor: AppColors.mustardGold,
          onTap: () => onSelected(author),
        ),
      ),
    };
    return labels[cubit.authorLabelView(author)]!();
  }
}
