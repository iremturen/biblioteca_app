part of '../home_presentation_imports.dart';

class ReaderProfilePage extends StatelessWidget {
  const ReaderProfilePage({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CommunityCubit, CommunityState>(
        builder: (context, state) {
          final cubit = context.read<CommunityCubit>();
          final views = <CommunityReaderStatus, Widget>{
            CommunityReaderStatus.initial: CustomScaffold(
              body: Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.large.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            CommunityReaderStatus.loading: CustomScaffold(
              body: Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.large.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            CommunityReaderStatus.failure: CustomScaffold(
              appBar: const CustomAppBar(
                model: CustomAppBarModel(
                  leading: CustomAppBarBackButton(),

                  bottom: CustomAppBarDivider(),
                ),
              ),
              body: StatusMessage(
                message: cubit.readerProfileErrorMessage,
                onRetry: cubit.loadReaderProfile,
              ),
            ),
            CommunityReaderStatus.success: ReaderProfileContent(cubit: cubit),
          };
          return views[state.readerStatus]!;
        },
      );
}
