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
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.tiny.value,
    children: [
      ..._shelfActions(context),
      LibraryBookOptionsMenu(
        isBusy: isBusy,
        onShelfSelected: onShelfSelected,
        onRemove: onRemove,
      ),
    ],
  );

  List<Widget> _shelfActions(BuildContext context) =>
      <LibraryShelfStatus, List<Widget>>{
        LibraryShelfStatus.wantToRead: [
          _action(
            context,
            label: AppStrings.libraryStartReading,
            icon: CupertinoIcons.book,
            onPressed: () => onShelfSelected(LibraryShelfStatus.reading),
          ),
        ],
        LibraryShelfStatus.reading: [
          _action(
            context,
            label: AppStrings.libraryFinishBook,
            icon: CupertinoIcons.checkmark_seal,
            onPressed: () => onShelfSelected(LibraryShelfStatus.finished),
          ),
          _noteButton(context),
        ],
        LibraryShelfStatus.finished: [
          _action(
            context,
            label: AppStrings.libraryRateBook,
            icon: CupertinoIcons.star,
            onPressed: () => _rateBook(context),
          ),
          _noteButton(context),
        ],
      }[book.shelf]!;

  Widget _noteButton(BuildContext context) => _action(
    context,
    label: _noteActionLabel,
    icon: <bool, IconData>{
      true: CupertinoIcons.pencil,
      false: CupertinoIcons.doc_text,
    }[book.hasNote]!,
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
        onPressed: libraryActionCallback(isBusy, onPressed),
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
    invokeIfPresent(rating, onRatingSelected);
  }

  String get _noteActionLabel => <bool, String>{
    true: AppStrings.libraryEditNote,
    false: AppStrings.libraryAddNote,
  }[book.hasNote]!;

  Future<void> _editNote(BuildContext context) async {
    final note = await BookNoteDialog.show(
      context,
      bookTitle: book.book.title,
      note: book.note,
    );
    invokeIfPresent(note, onNoteSelected);
  }
}
