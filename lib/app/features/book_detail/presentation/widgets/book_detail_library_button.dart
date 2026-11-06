part of '../book_detail_presentation_imports.dart';

class BookDetailLibraryButton extends StatelessWidget {
  const BookDetailLibraryButton({super.key, required this.book});

  final BookSummary book;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LibraryCubit, LibraryState>(
      builder: (context, state) {
        final savedBook = state.bookForWorkId(book.workId);
        final cubit = context.read<LibraryCubit>();

        return LiquidGlassMenu(
          menuWidth: AppSizes.bookDetailShelfMenuWidth,
          menuChildren: [
            for (final shelf in LibraryShelfStatus.values)
              LiquidGlassMenuItem(
                label: shelf.bookDetailLabel,
                onPressed: <bool, VoidCallback?>{
                  true: null,
                  false: () => cubit.saveBook(book, shelf),
                }[state.isMutating],
              ),
          ],
          triggerBuilder: (context, controller) => BookDetailLibraryButtonTrigger(
            controller: controller,
            isMutating: state.isMutating,
            isSaved: savedBook != null,
            label: <bool, String>{
              true: AppStrings.libraryAddToLibrary,
              false:
                  '${AppStrings.libraryInMyLibrary} · ${savedBook?.shelf.bookDetailLabel}',
            }[savedBook == null]!,
          ),
        );
      },
    );
  }
}
