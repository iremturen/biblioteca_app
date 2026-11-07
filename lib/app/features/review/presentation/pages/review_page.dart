part of '../review_presentation_imports.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, libraryState) => BlocBuilder<ReviewCubit, ReviewState>(
      builder: (context, reviewState) {
        final allBooks = libraryState.books
            .where(
              (book) =>
                  book.rating != null || book.note?.trim().isNotEmpty == true,
            )
            .toList(growable: false);
        final query = _query.trim().toLowerCase();
        final books = allBooks
            .where(
              (book) =>
                  query.isEmpty ||
                  book.book.title.toLowerCase().contains(query),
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
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.large.value,
                        AppSpacing.medium.value,
                        AppSpacing.large.value,
                        0,
                      ),
                      child: CustomSearchBar(
                        hintText: AppStrings.reviewSearchHint,
                        onChanged: (value) => setState(() => _query = value),
                      ),
                    ),
                  ),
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
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: StatusMessage(
                        message: query.isEmpty
                            ? AppStrings.reviewEmpty
                            : AppStrings.reviewSearchEmpty,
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
                                context.openBookDetail(book.book),
                            onEditRating: () =>
                                unawaited(_editRating(context, book)),
                            onEditNote: () =>
                                unawaited(_editNote(context, book)),
                            onDelete: () =>
                                unawaited(_deleteReview(context, book)),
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

  Future<void> _deleteReview(BuildContext context, LibraryBook book) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.profileDeleteReviewTitle),
        content: const Text(AppStrings.profileDeleteReviewMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text(AppStrings.settingsCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(AppStrings.settingsDeleteAccountConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final deleted = await context.read<ReviewCubit>().deleteReview(
      book.book.workId,
    );
    if (!context.mounted) return;
    if (deleted) {
      context.read<LibraryCubit>().clearBookReview(book.book.workId);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.read<ReviewCubit>().state.errorMessage ??
                'Could not delete review.',
          ),
        ),
      );
    }
  }
}
