part of '../book_detail_presentation_imports.dart';

class BookDetailContent extends StatelessWidget {
  const BookDetailContent({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onAuthorSelected,
  });

  final BookDetailState state;
  final VoidCallback onRetry;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookDetailCubit>();

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSpacing.large.value,
        AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        spacing: AppSpacing.medium.value,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BookDetailHeader(
            title: cubit.title,
            authors: cubit.authors,
            onAuthorSelected: onAuthorSelected,
            coverUrl: cubit.coverUrl,
            firstPublishDate: cubit.firstPublishDate,
          ),
          BookDetailLibraryButton(
            summary: cubit.displayBook,
            detail: state.detail,
          ),
          IndexedStack(
            index: cubit.contentIndex,
            children: [
              const SizedBox.shrink(),
              Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.small.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
              StatusMessage(
                message: state.errorMessage ?? AppStrings.bookDetailFailed,
                onRetry: onRetry,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.large.value,
                children: [
                  BookDetailSection(
                    title: AppStrings.bookDetailAbout,
                    child: ExpandableText(
                      text: cubit.description,
                      maxLines: AppSizes.expandableTextPreviewMaxLines,
                      expanded: state.isDescriptionExpanded,
                      onExpandedChanged: (_) => cubit.toggleDescription(),
                    ),
                  ),
                  BookDetailSubjects(
                    subjects: state.detail?.subjects ?? const [],
                  ),
                  MoreBooksByAuthorButton(
                    authors: cubit.authors,
                    onAuthorSelected: onAuthorSelected,
                  ),
                  BookDetailReviews(key: ValueKey(cubit.displayBook.workId)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
