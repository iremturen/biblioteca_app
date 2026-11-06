part of '../author_detail_presentation_imports.dart';

class AuthorWorksContent {
  const AuthorWorksContent({
    required this.state,
    required this.authorName,
    required this.onRetry,
    required this.onRetryMore,
    required this.onBookSelected,
  });

  final AuthorDetailState state;
  final String authorName;
  final VoidCallback onRetry;
  final VoidCallback onRetryMore;
  final ValueChanged<BookSummary> onBookSelected;

  List<Widget> slivers() => [
    ...<AuthorWorksView, List<Widget>>{
      AuthorWorksView.loading: [
        SliverToBoxAdapter(
          child: Center(
            child: CustomLoading(
              model: CustomLoadingModel(
                size: AppLoadingSize.medium.value,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
      AuthorWorksView.failure: [
        SliverToBoxAdapter(
          child: StatusMessage(
            message: state.worksErrorMessage ?? AppStrings.authorDetailFailed,
            onRetry: onRetry,
          ),
        ),
      ],
      AuthorWorksView.empty: const [
        SliverToBoxAdapter(
          child: StatusMessage(message: AppStrings.authorWorksEmpty),
        ),
      ],
      AuthorWorksView.content: [
        SliverList.builder(
          itemCount: state.works.length,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.small.value),
            child: BookListCard(
              book: state.works[index],
              fallbackAuthorName: authorName,
              onTap: () => onBookSelected(state.works[index]),
            ),
          ),
        ),
      ],
    }[state.worksView]!,
    ...<AuthorWorksTailView, List<Widget>>{
      AuthorWorksTailView.loading: [
        SliverToBoxAdapter(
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
      ],
      AuthorWorksTailView.failure: [
        SliverToBoxAdapter(
          child: Center(
            child: CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.profileRetry,
                onPressed: onRetryMore,
                fontSize: AppFontSize.small.value,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
      AuthorWorksTailView.more: [
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.medium.value)),
      ],
      AuthorWorksTailView.end: const [],
    }[state.worksTailView]!,
  ];
}
