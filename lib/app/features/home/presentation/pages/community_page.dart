part of '../home_presentation_imports.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) => CustomScaffold(
    constrainBody: true,
    appBar: const CustomAppBar(
      model: CustomAppBarModel(
        title: CustomAppBarTitle(text: AppStrings.communityTitle),

        centerTitle: true,

        leading: CustomAppBarBackButton(),

        bottom: CustomAppBarDivider(),
      ),
    ),
    body: SafeArea(
      top: false,
      child: BlocBuilder<CommunityCubit, CommunityState>(
        builder: (context, state) {
          final cubit = context.read<CommunityCubit>();
          final loading = Center(
            child: CustomLoading(
              model: CustomLoadingModel(
                size: AppLoadingSize.large.value,
                color: AppColors.primary,
              ),
            ),
          );
          final feed = CommunityFeedContent(
            onSearchChanged: cubit.onSearchChanged,
            onRefresh: cubit.refresh,
            onReaderSelected: (reader) => _openReader(context, reader),
          );
          final views = <CommunityStatus, Widget>{
            CommunityStatus.initial: loading,
            CommunityStatus.loading: loading,
            CommunityStatus.loadingMore: feed,
            CommunityStatus.success: feed,
            CommunityStatus.empty: feed,
            CommunityStatus.failure: StatusMessage(
              message: cubit.feedErrorMessage,
              onRetry: cubit.load,
            ),
          };
          return views[state.status]!;
        },
      ),
    ),
  );

  void _openReader(BuildContext context, ReaderProfilePreview profile) {
    context.push(
      AppRoutes.readerProfile.replaceFirst(
        ':username',
        Uri.encodeComponent(profile.username),
      ),
      extra: profile,
    );
  }
}
