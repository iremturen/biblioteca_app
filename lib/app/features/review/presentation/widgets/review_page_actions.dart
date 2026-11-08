part of '../review_presentation_imports.dart';

abstract final class ReviewPageActions {
  static Future<void> editRating(BuildContext context, LibraryBook book) async {
    final reviewCubit = context.read<ReviewCubit>();
    final libraryCubit = context.read<LibraryCubit>();
    final rating = await BookRatingDialog.show(
      context,
      confirmAction: reviewCubit.ratingDialogConfirmAction,
      bookTitle: book.book.title,
      rating: book.rating,
    );
    final result = await reviewCubit.savePageRating(book.book.workId, rating);
    final actions = <ReviewPageActionView, VoidCallback>{
      ReviewPageActionView.cancelled: () {},
      ReviewPageActionView.failed: () {},
      ReviewPageActionView.saved: () => libraryCubit.applySavedRating(
        saved: true,
        workId: book.book.workId,
        rating: rating,
      ),
    };
    actions[result]!();
  }

  static Future<void> editNote(BuildContext context, LibraryBook book) async {
    final reviewCubit = context.read<ReviewCubit>();
    final libraryCubit = context.read<LibraryCubit>();
    final note = await BookNoteDialog.show(
      context,
      bookTitle: book.book.title,
      note: book.note,
      maxLength: BookReview.maxNoteLength,
    );
    final result = await reviewCubit.savePageNote(book.book.workId, note);
    final actions = <ReviewPageActionView, VoidCallback>{
      ReviewPageActionView.cancelled: () {},
      ReviewPageActionView.failed: () {},
      ReviewPageActionView.saved: () => libraryCubit.applySavedNote(
        saved: true,
        workId: book.book.workId,
        note: note,
      ),
    };
    actions[result]!();
  }

  static Future<void> delete(BuildContext context, LibraryBook book) async {
    final reviewCubit = context.read<ReviewCubit>();
    final libraryCubit = context.read<LibraryCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const CustomText(
          model: CustomTextModel(text: AppStrings.profileDeleteReviewTitle),
        ),
        content: const CustomText(
          model: CustomTextModel(text: AppStrings.profileDeleteReviewMessage),
        ),
        actions: [
          CustomTextButton(
            model: CustomTextButtonModel(
              onPressed: () => Navigator.pop(dialogContext, false),
              text: AppStrings.settingsCancel,
            ),
          ),
          CustomTextButton(
            model: CustomTextButtonModel(
              onPressed: () => Navigator.pop(dialogContext, true),
              text: AppStrings.settingsDeleteAccountConfirm,
            ),
          ),
        ],
      ),
    );
    final result = await reviewCubit.deletePageReview(
      book.book.workId,
      confirmed,
    );
    final resultActions = <ReviewPageActionView, VoidCallback>{
      ReviewPageActionView.cancelled: () {},
      ReviewPageActionView.saved: () =>
          libraryCubit.clearBookReview(book.book.workId),
      ReviewPageActionView.failed: () => messenger.showSnackBar(
        SnackBar(
          content: CustomText(
            model: CustomTextModel(
              text:
                  reviewCubit.state.errorMessage ?? 'Could not delete review.',
            ),
          ),
        ),
      ),
    };
    resultActions[result]!();
  }
}
