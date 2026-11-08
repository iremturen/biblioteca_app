part of '../author_detail_presentation_imports.dart';

class AuthorDetailContent extends StatelessWidget {
  final AuthorDetailState state;
  final ScrollController scrollController;

  const AuthorDetailContent({
    super.key,
    required this.state,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthorDetailCubit>();
    final authorName = state.displayName;

    return NotificationListener<ScrollNotification>(
      onNotification: cubit.handleScrollNotification,
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.large.value,
              AppSpacing.large.value,
              AppSpacing.large.value,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: AuthorSummary(
                state: state,
                onRetry: cubit.retryAuthor,
                onBioExpanded: cubit.toggleBioExpanded,
                bioActionView: cubit.bioActionView,
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.large.value,
              AppSpacing.extraLarge.value,
              AppSpacing.large.value,
              AppSizes.navBarContentClearance +
                  MediaQuery.viewPaddingOf(context).bottom,
            ),
            sliver: AuthorWorksContent(
              model: AuthorWorksListModel(
                books: state.works,
                authorName: authorName,
                errorMessage: state.worksErrorMessage,
                worksView: state.worksView,
                footerView: state.worksFooterView,
              ),
              onRetry: cubit.retryWorks,
              onRetryMore: cubit.loadMoreWorks,
              onBookSelected: (book) => context.openBookDetail(
                BookSummary(
                  workId: book.workId,
                  title: book.title,
                  authorNames: [authorName],
                  authorKeys: [state.reference.authorId],
                  coverUrl: book.coverUrl,
                  firstPublishYear: book.firstPublishYear,
                ),
              ),
            ).sliver(),
          ),
        ],
      ),
    );
  }
}
