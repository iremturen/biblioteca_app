part of '../library_presentation_imports.dart';

class LibraryBookCardActions extends StatelessWidget {
  const LibraryBookCardActions({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onShelfSelected,
    required this.onRatingSelected,
    required this.onNoteSelected,
    required this.onRemove,
  });

  final LibraryBook book;
  final bool isBusy;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final ValueChanged<int> onRatingSelected;
  final ValueChanged<String> onNoteSelected;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    return Row(
      spacing: AppSpacing.tiny.value,
      children: [
        for (final action in cubit.actionsForShelf(book.shelf))
          _actionFor(context, action),
        LibraryBookOptionsMenu(
          isBusy: isBusy,
          onShelfSelected: onShelfSelected,
          onRemove: onRemove,
        ),
      ],
    );
  }

  Widget _actionFor(BuildContext context, LibraryBookAction action) => {
    LibraryBookAction.startReading: _action(
      context,
      label: AppStrings.libraryStartReading,
      icon: CupertinoIcons.book,
      onPressed: () => onShelfSelected(LibraryShelfStatus.reading),
    ),
    LibraryBookAction.finish: _action(
      context,
      label: AppStrings.libraryFinishBook,
      icon: CupertinoIcons.checkmark_seal,
      onPressed: () => onShelfSelected(LibraryShelfStatus.finished),
    ),
    LibraryBookAction.rate: _action(
      context,
      label: AppStrings.libraryRateBook,
      icon: CupertinoIcons.star,
      onPressed: () => _rateBook(context),
    ),
    LibraryBookAction.note: _noteButton(context),
  }[action]!;

  Widget _noteButton(BuildContext context) => _action(
    context,
    label: _noteActionLabel,
    icon: _hasNote ? CupertinoIcons.pencil : CupertinoIcons.doc_text,
    onPressed: () => _editNote(context),
  );

  Widget _action(
    BuildContext context, {
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) => Expanded(
    child: CustomButton(
      model: CustomButtonModel(
        text: label,
        icon: icon,
        iconSize: AppFontSize.medium.value,
        onPressed: isBusy ? null : onPressed,
        height: AppSizes.libraryActionButtonHeight,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        textStyle: Theme.of(context).textTheme.labelLarge,
        isExpanded: true,
      ),
    ),
  );

  Future<void> _rateBook(BuildContext context) async {
    final rating = await BookRatingDialog.show(
      context,
      rating: book.rating,
      bookTitle: book.book.title,
    );
    if (rating != null) onRatingSelected(rating);
  }

  bool get _hasNote => book.note?.trim().isNotEmpty == true;

  String get _noteActionLabel =>
      _hasNote ? AppStrings.libraryEditNote : AppStrings.libraryAddNote;

  Future<void> _editNote(BuildContext context) async {
    final note = await BookNoteDialog.show(
      context,
      bookTitle: book.book.title,
      note: book.note,
    );
    if (note != null) onNoteSelected(note);
  }
}
