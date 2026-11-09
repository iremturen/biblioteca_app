part of '../home_presentation_imports.dart';

class HomeSocialFeedContent extends StatelessWidget {
  const HomeSocialFeedContent({super.key, required this.cubit});

  final CommunityCubit cubit;

  @override
  Widget build(BuildContext context) {
    final posts = cubit.homeSocialFeedPosts;
    final views = <HomeSocialFeedView, Widget>{
      HomeSocialFeedView.loading: Center(
        child: CustomLoading(
          model: CustomLoadingModel(
            size: AppLoadingSize.small.value,
            color: AppColors.primary,
          ),
        ),
      ),
      HomeSocialFeedView.failure: StatusMessage(
        message: cubit.homeSocialFeedErrorMessage,
        onRetry: cubit.watchHomeFeed,
      ),
      HomeSocialFeedView.empty: const CustomText(
        model: CustomTextModel(
          text: AppStrings.reviewFeedEmpty,
          color: AppColors.warmGray,
        ),
      ),
      HomeSocialFeedView.posts: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalInset = AppSpacing.small.value;
          final cardWidth = (constraints.maxWidth - horizontalInset * 2)
              .clamp(0.0, AppSizes.homeSocialFeedCardWidth)
              .toDouble();
          return SizedBox(
            height: HomeSocialFeedLayout.height(
              context,
              posts,
              cardWidth: cardWidth,
            ),
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: horizontalInset),
              scrollDirection: Axis.horizontal,
              itemCount: posts.length,
              separatorBuilder: (context, index) =>
                  SizedBox(width: AppSpacing.medium.value),
              itemBuilder: (context, index) =>
                  HomeSocialFeedPostCard(post: posts[index], width: cardWidth),
            ),
          );
        },
      ),
    };

    return views[cubit.homeSocialFeedView]!;
  }
}
