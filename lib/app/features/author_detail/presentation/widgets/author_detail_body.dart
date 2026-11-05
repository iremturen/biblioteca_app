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
                if (state.author == null &&
                    state.status == AuthorDetailStatus.loading) {
                  return Center(
                    child: CustomLoading(
                      model: CustomLoadingModel(
                        size: AppLoadingSize.large.value,
                        color: AppColors.primary,
                      ),
                    ),
                  );
                }
                if (state.author == null &&
                    state.status == AuthorDetailStatus.failure) {
                  return StatusMessage(
                    message:
                        state.errorMessage ?? AppStrings.authorDetailFailed,
                    onRetry: () =>
                        context.read<AuthorDetailCubit>().retryAuthor(),
                  );
                }
                return AuthorDetailContent(
                  state: state,
                  scrollController: cubit.scrollController,
                );
              },
            ),
          ),
        ),
        Positioned(
          right: AppSpacing.large.value,
          bottom: AppSpacing.large.value,
          child: ScrollToTopButton(
            onPressed: () {
              final scrollController = cubit.scrollController;
              if (!scrollController.hasClients) return;
              scrollController.animateTo(
                0,
                duration: const Duration(
                  milliseconds: AppSizes.scrollToTopAnimationMilliseconds,
                ),
                curve: Curves.easeOutCubic,
              );
            },
          ),
        ),
      ],
    );
  }
}
