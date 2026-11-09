part of '../home_presentation_imports.dart';

class CommunityFeedSlivers extends StatelessWidget {
  const CommunityFeedSlivers({
    super.key,
    required this.cubit,
    required this.onRefresh,
    required this.onReaderSelected,
  });

  final CommunityCubit cubit;
  final Future<void> Function() onRefresh;
  final ValueChanged<ReaderProfilePreview> onReaderSelected;

  @override
  Widget build(BuildContext context) => SliverMainAxisGroup(
    slivers: [
      _CommunityFeedErrorSliver(cubit: cubit, onRetry: onRefresh),
      _CommunityFeedReadersSliver(
        cubit: cubit,
        onReaderSelected: onReaderSelected,
      ),
      CommunityReviewFeed(posts: cubit.visiblePosts),
      _CommunityFeedPaginationSliver(cubit: cubit),
    ],
  );
}

class _CommunityFeedErrorSliver extends StatelessWidget {
  const _CommunityFeedErrorSliver({required this.cubit, required this.onRetry});

  final CommunityCubit cubit;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => <CommunityFeedErrorView, Widget>{
    CommunityFeedErrorView.hidden: const SliverToBoxAdapter(
      child: SizedBox.shrink(),
    ),
    CommunityFeedErrorView.visible: SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
      sliver: SliverToBoxAdapter(
        child: StatusMessage(message: cubit.feedErrorMessage, onRetry: onRetry),
      ),
    ),
  }[cubit.feedErrorView]!;
}

class _CommunityFeedReadersSliver extends StatelessWidget {
  const _CommunityFeedReadersSliver({
    required this.cubit,
    required this.onReaderSelected,
  });

  final CommunityCubit cubit;
  final ValueChanged<ReaderProfilePreview> onReaderSelected;

  @override
  Widget build(BuildContext context) => <bool, Widget>{
    true: const SliverToBoxAdapter(child: SizedBox.shrink()),
    false: SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
      sliver: SliverToBoxAdapter(
        child: CommunityReaderSearchResults(
          readers: cubit.matchingReaders,
          onReaderSelected: onReaderSelected,
        ),
      ),
    ),
  }[cubit.isSearchQueryEmpty]!;
}

class _CommunityFeedPaginationSliver extends StatelessWidget {
  const _CommunityFeedPaginationSliver({required this.cubit});

  final CommunityCubit cubit;

  @override
  Widget build(BuildContext context) => <CommunityLoadMoreView, Widget>{
    CommunityLoadMoreView.hidden: const SliverToBoxAdapter(
      child: SizedBox.shrink(),
    ),
    CommunityLoadMoreView.loading: SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.medium.value),
        child: Center(
          child: CustomLoading(
            model: CustomLoadingModel(
              size: AppLoadingSize.small.value,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    ),
    CommunityLoadMoreView.retry: SliverToBoxAdapter(
      child: CustomTextButton(
        model: CustomTextButtonModel(
          text: AppStrings.communityLoadFailed,
          onPressed: cubit.loadMore,
        ),
      ),
    ),
  }[cubit.loadMoreView]!;
}
