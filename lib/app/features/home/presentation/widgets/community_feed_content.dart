part of '../home_presentation_imports.dart';

class CommunityFeedContent extends StatelessWidget {
  const CommunityFeedContent({
    super.key,
    required this.onSearchChanged,
    required this.onRefresh,
    required this.onReaderSelected,
  });

  final ValueChanged<String> onSearchChanged;
  final Future<void> Function() onRefresh;
  final ValueChanged<ReaderProfilePreview> onReaderSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CommunityCubit>();
    return Column(
      children: [
        _CommunitySearchBar(onChanged: onSearchChanged),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            color: AppColors.primary,
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                cubit.handleFeedScroll(notification.metrics.extentAfter);
                return false;
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  CommunityFeedSlivers(
                    cubit: cubit,
                    onRefresh: onRefresh,
                    onReaderSelected: onReaderSelected,
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height:
                          AppSizes.navBarContentClearance +
                          MediaQuery.viewPaddingOf(context).bottom,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CommunitySearchBar extends StatelessWidget {
  const _CommunitySearchBar({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.large.value,
      AppSpacing.medium.value,
      AppSpacing.large.value,
      AppSpacing.small.value,
    ),
    child: BlocBuilder<CommunityCubit, CommunityState>(
      builder: (context, state) {
        final cubit = context.read<CommunityCubit>();
        return CustomSearchBar(
          model: CustomSearchBarModel(
            controller: cubit.searchController,
            focusNode: cubit.searchFocusNode,
            hasFocus: state.searchHasFocus,
            hasText: state.searchHasText,
            hintText: AppStrings.communitySearchUsers,
            onChanged: onChanged,
            onClear: cubit.clearSearch,
          ),
        );
      },
    ),
  );
}
