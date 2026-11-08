part of '../library_presentation_imports.dart';

class LibraryBookCardActionButton extends StatelessWidget {
  const LibraryBookCardActionButton({
    super.key,
    required this.action,
    required this.book,
    required this.isBusy,
    required this.width,
    required this.onShelfSelected,
    required this.onRatingSelected,
    required this.onNoteSelected,
  });

  final LibraryBookAction action;
  final LibraryBook book;
  final bool isBusy;
  final double width;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final ValueChanged<int> onRatingSelected;
  final ValueChanged<String> onNoteSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    final enabled = cubit.actionEnabledView(isBusy);
    final presentation = cubit.actionPresentation(book, action);
    return SizedBox(
      width: width,
      child: CustomButton(
        model: CustomButtonModel(
          text: presentation.label,
          icon: presentation.icon,
          iconSize: AppFontSize.medium.value,
          onPressed: <LibraryActionEnabledView, VoidCallback?>{
            LibraryActionEnabledView.enabled: () => _handleAction(context),
            LibraryActionEnabledView.disabled: null,
          }[enabled],
          height: AppSizes.libraryActionButtonHeight,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          textStyle: Theme.of(context).textTheme.labelLarge,
          isExpanded: true,
        ),
      ),
    );
  }

  void _handleAction(BuildContext context) => <LibraryBookAction, VoidCallback>{
    LibraryBookAction.startReading: () =>
        onShelfSelected(LibraryShelfStatus.reading),
    LibraryBookAction.finish: () =>
        onShelfSelected(LibraryShelfStatus.finished),
    LibraryBookAction.rate: () => _rateBook(context),
    LibraryBookAction.note: () => _editNote(context),
  }[action]!();

  Future<void> _rateBook(BuildContext context) async {
    final cubit = context.read<LibraryCubit>();
    final rating = await BookRatingDialog.show(
      context,
      confirmAction: cubit.ratingDialogConfirmAction,
      rating: book.rating,
      bookTitle: book.book.title,
    );
    cubit.dispatchDialogResult(rating, onRatingSelected);
  }

  Future<void> _editNote(BuildContext context) async {
    final cubit = context.read<LibraryCubit>();
    final note = await BookNoteDialog.show(
      context,
      bookTitle: book.book.title,
      note: book.note,
      maxLength: BookReview.maxNoteLength,
    );
    cubit.dispatchDialogResult(note, onNoteSelected);
  }
}
