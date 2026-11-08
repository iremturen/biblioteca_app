part of '../library_presentation_imports.dart';

class LibraryBookProgressEditButton extends StatelessWidget {
  const LibraryBookProgressEditButton({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onProgressSelected,
  });

  final LibraryBook book;
  final bool isBusy;
  final Future<bool> Function((int, int) pages) onProgressSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
    return IconButton(
      tooltip: AppStrings.libraryProgressUpdate,
      onPressed: <LibraryActionEnabledView, VoidCallback?>{
        LibraryActionEnabledView.enabled: () => _editProgress(context),
        LibraryActionEnabledView.disabled: null,
      }[cubit.actionEnabledView(isBusy)],
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints.tightFor(
        width: AppSizes.libraryProgressButtonSize,
        height: AppSizes.libraryProgressButtonSize,
      ),
      padding: EdgeInsets.zero,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.terracotta,
        foregroundColor: AppColors.white,
        shape: const CircleBorder(),
      ),
      icon: CustomIcon(
        model: CustomIconModel(
          icon: Icons.edit_outlined,
          size: AppLoadingSize.small.value,
          color: AppColors.white,
        ),
      ),
    );
  }

  Future<void> _editProgress(BuildContext context) async {
    final cubit = context.read<LibraryCubit>();
    final pages = await LibraryBookDialog.showProgress(
      context,
      currentPage: book.effectiveCurrentPage,
      totalPages: book.totalPages,
      bookTitle: book.book.title,
    );
    await cubit.dispatchAsyncDialogResult(pages, (value) async {
      await onProgressSelected(value);
    });
  }
}
