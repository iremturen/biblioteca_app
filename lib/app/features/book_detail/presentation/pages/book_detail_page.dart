part of '../book_detail_presentation_imports.dart';

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({super.key, required this.workId, this.summary});

  final String workId;
  final BookSummary? summary;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        model: CustomAppBarModel(
          leading: CustomAppBarBackButton(),
          bottom: CustomAppBarDivider(),
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: DeviceSize.contentWidth(context),
          child: BlocBuilder<BookDetailCubit, BookDetailState>(
            builder: (context, state) {
              final cubit = context.read<BookDetailCubit>();
              return IndexedStack(
                index: cubit.pageContentIndex,
                children: [
                  Center(
                    child: CustomLoading(
                      model: CustomLoadingModel(
                        size: AppLoadingSize.large.value,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  StatusMessage(
                    message: state.errorMessage ?? AppStrings.bookDetailFailed,
                    onRetry: () => _load(context),
                  ),
                  BookDetailContent(
                    state: state,
                    onRetry: () => _load(context),
                    onAuthorSelected: context.openAuthorDetail,
                  ),
                ],
              );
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
