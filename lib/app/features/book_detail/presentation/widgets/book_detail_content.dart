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
    final summary = state.summary;
    final detail = state.detail;
    final authorNames = summary?.authorNames ?? const <String>[];
    final authorKeys = detail?.authorKeys.isNotEmpty == true
        ? detail!.authorKeys
        : summary?.authorKeys ?? const <String>[];
    final authors = [
      for (var index = 0; index < authorNames.length; index++)
        AuthorReference(
          authorId: index < authorKeys.length ? authorKeys[index] : '',
          name: authorNames[index],
        ),
    ];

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
            title: detail?.title.isNotEmpty == true
                ? detail!.title
                : summary?.title ?? AppStrings.exploreUntitledBook,
            authors: authors,
            onAuthorSelected: onAuthorSelected,
            coverUrl: detail?.coverUrl ?? summary?.coverUrl,
            firstPublishDate:
                detail?.firstPublishDate ??
                summary?.firstPublishYear?.toString(),
          ),
          if (summary != null || detail != null)
            BookDetailLibraryButton(summary: summary, detail: detail),
          if (state.status == BookDetailStatus.loading)
            Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
          if (state.status == BookDetailStatus.failure)
            StatusMessage(
              message: state.errorMessage ?? AppStrings.bookDetailFailed,
              onRetry: onRetry,
            ),

          if (state.status == BookDetailStatus.success) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.large.value,
              children: [
                BookDetailSection(
                  title: AppStrings.bookDetailAbout,
                  child: ExpandableText(
                    text:
                        detail?.description ??
                        AppStrings.bookDetailNoDescription,
                    maxLines: AppSizes.expandableTextPreviewMaxLines,
                    expanded: state.isDescriptionExpanded,
                    onExpandedChanged: (_) =>
                        context.read<BookDetailCubit>().toggleDescription(),
                  ),
                ),
                BookDetailSubjects(subjects: detail?.subjects ?? const []),
                MoreBooksByAuthorButton(
                  authors: authors,
                  onAuthorSelected: onAuthorSelected,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
