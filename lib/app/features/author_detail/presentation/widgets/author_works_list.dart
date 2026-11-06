part of '../author_detail_presentation_imports.dart';

class AuthorWorksList {
  const AuthorWorksList({
    required this.state,
    required this.onRetry,
    required this.onRetryMore,
    required this.onBookSelected,
  });

  final AuthorDetailState state;
  final VoidCallback onRetry;
  final VoidCallback onRetryMore;
  final ValueChanged<BookSummary> onBookSelected;

  List<Widget> slivers() => [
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
    ...AuthorWorksContent(
      state: state,
      authorName: state.displayName,
      onRetry: onRetry,
      onRetryMore: onRetryMore,
      onBookSelected: onBookSelected,
    ).slivers(),
  ];
}
