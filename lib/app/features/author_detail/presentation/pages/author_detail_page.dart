part of '../author_detail_presentation_imports.dart';

class AuthorDetailPage extends StatefulWidget {
  const AuthorDetailPage({super.key, required this.reference});

  final AuthorReference reference;

  @override
  State<AuthorDetailPage> createState() => _AuthorDetailPageState();
}

class _AuthorDetailPageState extends State<AuthorDetailPage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: Stack(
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
      ),
    );
  }
}
