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
    final actions = cubit.actionsForShelf(book.shelf);
    return Row(
      spacing: AppSpacing.tiny.value,
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => SizedBox(
              height: AppSizes.libraryActionButtonHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: actions.length,
                itemBuilder: (context, index) => LibraryBookCardActionButton(
                  action: actions[index],
                  book: book,
                  isBusy: isBusy,
                  width:
                      (constraints.maxWidth -
                          AppSpacing.tiny.value * (actions.length - 1)) /
                      actions.length,
                  onRatingSelected: onRatingSelected,
                  onNoteSelected: onNoteSelected,
                  onShelfSelected: onShelfSelected,
                ),
                separatorBuilder: (context, index) =>
                    SizedBox(width: AppSpacing.tiny.value),
              ),
            ),
          ),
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
