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
    final author = state.author;
    final authorName = author?.name.isNotEmpty == true
        ? author!.name
        : state.reference.name;

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollUpdateNotification &&
            notification.metrics.axis == Axis.vertical &&
            notification.metrics.extentAfter <
                AppSizes.authorWorksPaginationThreshold) {
          cubit.loadMoreWorks();
        }
        return false;
      },
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.large.value,
              AppSpacing.large.value,
              AppSpacing.large.value,
              AppSizes.navBarContentClearance +
                  MediaQuery.viewPaddingOf(context).bottom,
            ),
            sliver: SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: AuthorSummary(
                    state: state,
                    onRetry: cubit.retryAuthor,
                    onBioExpanded: cubit.toggleBioExpanded,
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(top: AppSpacing.extraLarge.value),
                  sliver: SliverMainAxisGroup(
                    slivers: AuthorWorksList(
                      model: AuthorWorksListModel(
                        books: state.works,
                        authorName: authorName,
                        isLoading: state.isLoadingWorks,
                        isLoadingMore: state.isLoadingMore,
                        hasReachedEnd: state.hasReachedEnd,
                        errorMessage: state.worksErrorMessage,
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
                    ).slivers(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
