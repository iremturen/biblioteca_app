part of '../library_presentation_imports.dart';

class LibraryBookCardActionButton extends StatelessWidget {
  const LibraryBookCardActionButton({
    super.key,
    required this.action,
    required this.book,
    required this.isBusy,
    required this.onShelfSelected,
    required this.onRatingSelected,
    required this.onNoteSelected,
  });

  final LibraryBookAction action;
  final LibraryBook book;
  final bool isBusy;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final ValueChanged<int> onRatingSelected;
  final ValueChanged<String> onNoteSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    final enabled = cubit.actionEnabledView(isBusy);
    return Expanded(
      child: CustomButton(
        model: CustomButtonModel(
          text: _labels(cubit)[action]!,
          icon: _icons(cubit)[action]!,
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

  Map<LibraryBookAction, String> _labels(LibraryCubit cubit) => {
    LibraryBookAction.startReading: AppStrings.libraryStartReading,
    LibraryBookAction.finish: AppStrings.libraryFinishBook,
    LibraryBookAction.rate: AppStrings.libraryRateBook,
    LibraryBookAction.note: <LibraryNoteActionView, String>{
      LibraryNoteActionView.add: AppStrings.libraryAddNote,
      LibraryNoteActionView.edit: AppStrings.libraryEditNote,
    }[cubit.noteActionView(book)]!,
  };

  Map<LibraryBookAction, IconData> _icons(LibraryCubit cubit) => {
    LibraryBookAction.startReading: CupertinoIcons.book,
    LibraryBookAction.finish: CupertinoIcons.checkmark_seal,
    LibraryBookAction.rate: CupertinoIcons.star,
    LibraryBookAction.note: <LibraryNoteActionView, IconData>{
      LibraryNoteActionView.add: CupertinoIcons.doc_text,
      LibraryNoteActionView.edit: CupertinoIcons.pencil,
    }[cubit.noteActionView(book)]!,
  };

  void _handleAction(BuildContext context) => <LibraryBookAction, VoidCallback>{
    LibraryBookAction.startReading: () =>
        onShelfSelected(LibraryShelfStatus.reading),
    LibraryBookAction.finish: () =>
        onShelfSelected(LibraryShelfStatus.finished),
    LibraryBookAction.rate: () => _rateBook(context),
    LibraryBookAction.note: () => _editNote(context),
  }[action]!();

  Future<void> _rateBook(BuildContext context) async {
    final rating = await BookRatingDialog.show(
      context,
      rating: book.rating,
      bookTitle: book.book.title,
    );
    if (rating != null) onRatingSelected(rating);
  }

  Future<void> _editNote(BuildContext context) async {
    final note = await BookNoteDialog.show(
      context,
      bookTitle: book.book.title,
      note: book.note,
    );
    if (note != null) onNoteSelected(note);
  }
}
