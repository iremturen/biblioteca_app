import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../domain/models/library_book.dart';
import 'library_book_progress_display.dart';
import 'library_book_progress_edit_button.dart';

class LibraryBookProgressSection extends StatelessWidget {
  const LibraryBookProgressSection({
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
    return Row(
      spacing: AppSpacing.small.value,
      children: [
        Expanded(child: LibraryBookProgressDisplay(book: book)),
        LibraryBookProgressEditButton(
          book: book,
          isBusy: isBusy,
          onProgressSelected: onProgressSelected,
        ),
      ],
    );
  }
}
