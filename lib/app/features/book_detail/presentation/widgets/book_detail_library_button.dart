import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/liquid_glass_menu.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../domain/models/book_detail.dart';
import 'book_detail_library_button_trigger.dart';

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
        final savedBook = _findSavedBook(state.books, book.workId);
        final cubit = context.read<LibraryCubit>();

        return LiquidGlassMenu(
          menuWidth: AppSizes.bookDetailShelfMenuWidth,
          menuChildren: [
            for (final shelf in LibraryShelfStatus.values)
              LiquidGlassMenuItem(
                label: _shelfLabel(shelf),
                onPressed: state.isMutating
                    ? null
                    : () => cubit.saveBook(book, shelf),
              ),
          ],
          triggerBuilder: (context, controller) =>
              BookDetailLibraryButtonTrigger(
                controller: controller,
                isMutating: state.isMutating,
                isSaved: savedBook != null,
                label: savedBook == null
                    ? AppStrings.libraryAddToLibrary
                    : '${AppStrings.libraryInMyLibrary} · ${_shelfLabel(savedBook.shelf)}',
              ),
        );
      },
    );
  }

  LibraryBook? _findSavedBook(List<LibraryBook> books, String workId) {
    for (final book in books) {
      if (book.book.workId == workId) return book;
    }
    return null;
  }

  String _shelfLabel(LibraryShelfStatus shelf) => switch (shelf) {
    LibraryShelfStatus.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading => AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished => AppStrings.libraryShelfFinished,
  };
}
