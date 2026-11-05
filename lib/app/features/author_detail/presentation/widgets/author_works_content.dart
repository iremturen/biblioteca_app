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

  List<Widget> slivers() {
    if (model.isLoading && model.books.isEmpty) {
      return [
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
      ];
    }
    if (model.errorMessage != null && model.books.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: StatusMessage(message: model.errorMessage!, onRetry: onRetry),
        ),
      ];
    }
    if (model.books.isEmpty) {
      return const [
        SliverToBoxAdapter(
          child: StatusMessage(message: AppStrings.authorWorksEmpty),
        ),
      ];
    }

    return [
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
            fallbackAuthorName: model.authorName,
            onTap: () => onBookSelected(model.books[index]),
          ),
        ),
      ),
      if (model.isLoadingMore)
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
        )
      else if (model.errorMessage != null)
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
        )
      else if (!model.hasReachedEnd)
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.medium.value)),
    ];
  }
}
