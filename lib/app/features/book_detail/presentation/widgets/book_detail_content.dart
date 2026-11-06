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
            title: state.displayTitle,
            authors: state.authors,
            onAuthorSelected: onAuthorSelected,
            coverUrl: state.coverUrl,
            firstPublishDate: state.publishDate,
          ),
          ...<bool, List<Widget>>{
            true: [
              BookDetailLibraryButton(
                book:
                    state.libraryBook ??
                    const BookSummary(workId: '', title: '', authorNames: []),
              ),
            ],
            false: const [],
          }[state.hasLibraryBook]!,
          ...<BookDetailSectionsView, List<Widget>>{
            BookDetailSectionsView.loading: [
              Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.small.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
            BookDetailSectionsView.failure: [
              StatusMessage(message: state.failureText, onRetry: onRetry),
            ],
            BookDetailSectionsView.success: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.large.value,
                children: [
                  BookDetailSection(
                    title: AppStrings.bookDetailAbout,
                    child: ExpandableText(
                      text: state.description,
                      maxLines: AppSizes.expandableTextPreviewMaxLines,
                      expanded: state.isDescriptionExpanded,
                      onExpandedChanged: (_) =>
                          context.read<BookDetailCubit>().toggleDescription(),
                    ),
                  ),
                  BookDetailSubjects(subjects: state.subjects),
                  MoreBooksByAuthorButton(
                    authors: state.authors,
                    onAuthorSelected: onAuthorSelected,
                  ),
                ],
              ),
            ],
            BookDetailSectionsView.empty: const [],
          }[state.sectionsView]!,
        ],
      ),
    );
  }
}
