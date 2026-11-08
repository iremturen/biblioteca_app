part of '../review_presentation_imports.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, libraryState) => BlocBuilder<ReviewCubit, ReviewState>(
      builder: (context, reviewState) {
        final cubit = context.read<ReviewCubit>();
        final books = cubit.filterReviewBooks(
          libraryState.books,
          reviewState.searchQuery,
        );
        final errorMessage =
            reviewState.errorMessage ?? libraryState.errorMessage;
        final showError = cubit.showReviewError(errorMessage, books);
        final contentIndex = cubit.reviewPageContentIndex(
          libraryStatus: libraryState.status,
          libraryBooks: libraryState.books,
          filteredBooks: books,
        );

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
                        controller: cubit.searchController,
                        focusNode: cubit.searchFocusNode,
                        hasFocus: reviewState.searchHasFocus,
                        hasText: reviewState.searchHasText,
                        hintText: AppStrings.reviewSearchHint,
                        onChanged: cubit.updateSearchQuery,
                        onClear: cubit.clearSearch,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.large.value,
                        AppSpacing.medium.value,
                        AppSpacing.large.value,
                        0,
                      ),
                      child: {
                        true: CustomText(
                          model: CustomTextModel(
                            text: errorMessage ?? '',
                            style: const TextStyle(color: AppColors.terracotta),
                          ),
                        ),
                        false: const SizedBox.shrink(),
                      }[showError]!,
                    ),
                  ),
                  <int, Widget>{
                    0: SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: CustomLoading(
                          model: CustomLoadingModel(
                            size: AppLoadingSize.large.value,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    1: SliverFillRemaining(
                      hasScrollBody: false,
                      child: StatusMessage(
                        message:
                            libraryState.errorMessage ??
                            AppStrings.libraryLoadFailed,
                        onRetry: context.read<LibraryCubit>().load,
                      ),
                    ),
                    2: SliverFillRemaining(
                      hasScrollBody: false,
                      child: StatusMessage(
                        message: cubit.reviewEmptyMessage(
                          reviewState.searchQuery,
                        ),
                        messageColor: AppColors.warmGray,
                      ),
                    ),
                    3: SliverPadding(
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
                  }[contentIndex]!,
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
