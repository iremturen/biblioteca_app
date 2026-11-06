part of '../book_detail_presentation_imports.dart';

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({super.key, required this.workId, this.summary});

  final String workId;
  final BookSummary? summary;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: BlocBuilder<BookDetailCubit, BookDetailState>(
            builder: (context, state) {
              return <BookDetailPageView, Widget>{
                BookDetailPageView.loading: Center(
                  child: CustomLoading(
                    model: CustomLoadingModel(
                      size: AppLoadingSize.large.value,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                BookDetailPageView.failure: StatusMessage(
                  message: state.failureText,
                  onRetry: () => _load(context),
                ),
                BookDetailPageView.content: BookDetailContent(
                  state: state,
                  onRetry: () => _load(context),
                  onAuthorSelected: context.openAuthorDetail,
                ),
              }[state.pageView]!;
            },
          ),
        ),
      ),
    );
  }

  void _load(BuildContext context) {
    context.read<BookDetailCubit>().load(workId, summary: summary);
  }
}
