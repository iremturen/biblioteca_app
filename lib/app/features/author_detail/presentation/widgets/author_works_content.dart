part of '../author_detail_presentation_imports.dart';

class AuthorWorksContent {
  const AuthorWorksContent({
    required this.model,
    required this.onRetry,
    required this.onRetryMore,
    required this.onBookSelected,
  });

  final AuthorWorksListModel model;
  final VoidCallback onRetry;
  final VoidCallback onRetryMore;
  final ValueChanged<BookSummary> onBookSelected;

  Widget sliver() {
    final workViews = <AuthorWorksView, List<Widget> Function()>{
      AuthorWorksView.loading: () => [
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
      AuthorWorksView.error: () => [
        SliverToBoxAdapter(
          child: StatusMessage(message: model.errorMessage!, onRetry: onRetry),
        ),
      ],
      AuthorWorksView.empty: () => const [
        SliverToBoxAdapter(
          child: StatusMessage(message: AppStrings.authorWorksEmpty),
        ),
      ],
      AuthorWorksView.list: () => [
        SliverList.builder(
          itemCount: model.books.length,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.only(
              bottom: index == model.books.length - 1
                  ? 0
                  : AppSpacing.small.value,
            ),
            child: BookListCard(
              book: model.books[index],
              presentation: context
                  .read<AuthorDetailCubit>()
                  .bookListCardPresentation(
                    model.books[index],
                    fallbackAuthorName: model.authorName,
                  ),
              onTap: () => onBookSelected(model.books[index]),
            ),
          ),
        ),
      ],
    };
    final footerViews = <AuthorWorksFooterView, Widget>{
      AuthorWorksFooterView.loading: SliverToBoxAdapter(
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
      AuthorWorksFooterView.error: SliverToBoxAdapter(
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
      AuthorWorksFooterView.spacer: SliverToBoxAdapter(
        child: SizedBox(height: AppSpacing.medium.value),
      ),
      AuthorWorksFooterView.none: const SliverToBoxAdapter(
        child: SizedBox.shrink(),
      ),
    };

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.small.value),
            child: CustomText(
              model: CustomTextModel(
                text: AppStrings.authorWorksTitle,
                fontSize: AppFontSize.large.value,
                fontWeight: AppFontWeight.bold.value,
              ),
            ),
          ),
        ),
        ...workViews[model.worksView]!(),
        footerViews[model.footerView]!,
      ],
    );
  }
}
