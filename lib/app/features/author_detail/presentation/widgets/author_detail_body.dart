part of '../author_detail_presentation_imports.dart';

class AuthorDetailBody extends StatefulWidget {
  const AuthorDetailBody({super.key});

  @override
  State<AuthorDetailBody> createState() => _AuthorDetailBodyState();
}

class _AuthorDetailBodyState extends State<AuthorDetailBody> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  scrollController: _scrollController,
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
              if (!_scrollController.hasClients) return;
              _scrollController.animateTo(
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
