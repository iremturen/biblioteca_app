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
          LibraryBookCardActionButton(
            action: action,
            book: book,
            isBusy: isBusy,
            onRatingSelected: onRatingSelected,
            onNoteSelected: onNoteSelected,
            onShelfSelected: onShelfSelected,
          ),
        LibraryBookOptionsMenu(
          isBusy: isBusy,
          onShelfSelected: onShelfSelected,
          onRemove: onRemove,
        ),
      ],
    );
  }
}
