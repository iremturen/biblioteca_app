part of '../author_detail_presentation_imports.dart';

class AuthorDetailBody extends StatelessWidget {
  const AuthorDetailBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthorDetailCubit>();
    return Stack(
      children: [
        Center(
          child: SizedBox(
            width: DeviceSize.contentWidth(context),
            child: BlocBuilder<AuthorDetailCubit, AuthorDetailState>(
              builder: (context, state) {
                return <AuthorDetailView, Widget>{
                  AuthorDetailView.loading: Center(
                    child: CustomLoading(
                      model: CustomLoadingModel(
                        size: AppLoadingSize.large.value,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  AuthorDetailView.failure: StatusMessage(
                    message:
                        state.errorMessage ?? AppStrings.authorDetailFailed,
                    onRetry: cubit.retryAuthor,
                  ),
                  AuthorDetailView.content: AuthorDetailContent(
                    state: state,
                    scrollController: cubit.scrollController,
                  ),
                }[state.view]!;
              },
            ),
          ),
        ),
        Positioned(
          right: AppSpacing.large.value,
          bottom: AppSpacing.large.value,
          child: ScrollToTopButton(onPressed: cubit.scrollToTop),
        ),
      ],
    );
  }
}
