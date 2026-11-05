part of '../review_presentation_imports.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, libraryState) => BlocBuilder<ReviewCubit, ReviewState>(
      builder: (context, reviewState) {
        final books = libraryState.books
            .where(
              (book) =>
                  book.rating != null || book.note?.trim().isNotEmpty == true,
            )
            .toList(growable: false);
        final errorMessage =
            reviewState.errorMessage ?? libraryState.errorMessage;

        return CustomScaffold(
          constrainBody: true,
          backgroundColor: AppColors.background,
          appBar: const CustomAppBar(
            model: CustomAppBarModel(
              title: AppStrings.reviewTitle,
              centerTitle: true,
              showDivider: true,
            ),
          ),
          body: SafeArea(
            top: false,
            bottom: false,
            child: RefreshIndicator(
              onRefresh: context.read<LibraryCubit>().load,
              color: AppColors.primary,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  if (errorMessage != null && books.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.large.value,
                          AppSpacing.medium.value,
                          AppSpacing.large.value,
                          0,
                        ),
                        child: CustomText(
                          model: CustomTextModel(
                            text: errorMessage,
                            style: const TextStyle(color: AppColors.terracotta),
                          ),
                        ),
                      ),
                    ),
                  if (libraryState.status == LibraryLoadStatus.loading &&
                      libraryState.books.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: CustomLoading(
                          model: CustomLoadingModel(
                            size: AppLoadingSize.large.value,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    )
                  else if (libraryState.status == LibraryLoadStatus.failure &&
                      libraryState.books.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: StatusMessage(
                        message:
                            libraryState.errorMessage ??
                            AppStrings.libraryLoadFailed,
                        onRetry: context.read<LibraryCubit>().load,
                      ),
                    )
                  else if (books.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: StatusMessage(
                        message: AppStrings.reviewEmpty,
                        messageColor: AppColors.warmGray,
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.large.value,
                        AppSpacing.medium.value,
                        AppSpacing.large.value,
                        AppSizes.navBarContentClearance +
                            MediaQuery.viewPaddingOf(context).bottom,
                      ),
                      sliver: SliverList.separated(
                        itemCount: books.length,
                        separatorBuilder: (_, _) =>
                            SizedBox(height: AppSpacing.small.value),
                        itemBuilder: (context, index) {
                          final book = books[index];
                          return ReviewBookCard(
                            book: book,
                            isBusy:
                                libraryState.isMutating || reviewState.isSaving,
                            onBookSelected: () =>
                                _openBookDetail(context, book.book),
                            onEditRating: () =>
                                unawaited(_editRating(context, book)),
                            onEditNote: () =>
                                unawaited(_editNote(context, book)),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );

  Future<void> _editRating(BuildContext context, LibraryBook book) async {
    final rating = await BookRatingDialog.show(
      context,
      bookTitle: book.book.title,
      rating: book.rating,
    );
    if (rating == null || !context.mounted) return;
    final saved = await context.read<ReviewCubit>().saveRating(
      book.book.workId,
      rating,
    );
    if (saved && context.mounted) {
      context.read<LibraryCubit>().updateBookRating(book.book.workId, rating);
    }
  }

  Future<void> _editNote(BuildContext context, LibraryBook book) async {
    final note = await BookNoteDialog.show(
      context,
      bookTitle: book.book.title,
      note: book.note,
    );
    if (note == null || !context.mounted) return;
    final saved = await context.read<ReviewCubit>().saveNote(
      book.book.workId,
      note,
    );
    if (saved && context.mounted) {
      context.read<LibraryCubit>().updateBookNote(
        book.book.workId,
        note.trim().isEmpty ? null : note.trim(),
      );
    }
  }

  void _openBookDetail(BuildContext context, BookSummary book) {
    context.openBookDetail(book);
  }
}
