import 'package:flutter/material.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/library_book.dart';
import 'library_book_dialog.dart';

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
    return IconButton(
      tooltip: AppStrings.libraryProgressUpdate,
      onPressed: isBusy ? null : () => _editProgress(context),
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
      icon: Icon(Icons.edit_outlined, size: AppLoadingSize.small.value),
    );
  }

  Future<void> _editProgress(BuildContext context) async {
    final pages = await LibraryBookDialog.showProgress(
      context,
      currentPage: book.effectiveCurrentPage,
      totalPages: book.totalPages,
      bookTitle: book.book.title,
    );
    if (pages == null) return;

    await onProgressSelected(pages);
  }
}
