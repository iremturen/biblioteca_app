part of '../book_detail_presentation_imports.dart';

class BookDetailLibraryButton extends StatelessWidget {
  const BookDetailLibraryButton({
    super.key,
    required this.summary,
    required this.detail,
  });

  final BookSummary? summary;
  final BookDetail? detail;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LibraryCubit, LibraryState>(
      builder: (context, state) {
        final book = detail?.toSummary(carried: summary) ?? summary!;
        final cubit = context.read<LibraryCubit>();
        final savedBook = cubit.findBook(book.workId);

        return LiquidGlassMenu(
          menuWidth: AppSizes.bookDetailShelfMenuWidth,
          menuChildren: [
            for (final shelf in LibraryShelfStatus.values)
              LiquidGlassMenuItem(
                label: cubit.shelfLabel(shelf),
                onPressed: state.isMutating
                    ? null
                    : () => cubit.saveBook(book, shelf),
              ),
          ],
          triggerBuilder: (context, controller) => BookDetailLibraryButtonTrigger(
            controller: controller,
            isMutating: state.isMutating,
            isSaved: savedBook != null,
            label: savedBook == null
                ? AppStrings.libraryAddToLibrary
                : '${AppStrings.libraryInMyLibrary} · ${cubit.shelfLabel(savedBook.shelf)}',
          ),
        );
      },
    );
  }
}
