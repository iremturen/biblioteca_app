part of '../author_detail_presentation_imports.dart';

class AuthorDetailBody extends StatelessWidget {
  const AuthorDetailBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthorDetailCubit>();
    return Stack(
      children: [
        BlocBuilder<AuthorDetailCubit, AuthorDetailState>(
          builder: (context, state) {
            final views = <AuthorDetailPageView, Widget>{
              AuthorDetailPageView.loading: Center(
                child: CustomLoading(
                  model: CustomLoadingModel(
                    size: AppLoadingSize.large.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
              AuthorDetailPageView.error: StatusMessage(
                message: state.errorMessage ?? AppStrings.authorDetailFailed,
                onRetry: cubit.retryAuthor,
              ),
              AuthorDetailPageView.content: AuthorDetailContent(
                state: state,
                scrollController: cubit.scrollController,
              ),
            };
            return views[state.pageView]!;
          },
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
