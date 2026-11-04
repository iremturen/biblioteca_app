import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../domain/models/library_book.dart';
import '../library_shelf_presentation.dart';
import 'library_book_card_actions.dart';
import 'library_book_card_header.dart';
import 'library_book_progress_section.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class LibraryBookCard extends StatelessWidget {
  const LibraryBookCard({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onBookSelected,
    required this.onShelfSelected,
    required this.onProgressSelected,
    required this.onRatingSelected,
    required this.onNoteSelected,
    required this.onRemove,
    this.showShelfActions = true,
  });

  final LibraryBook book;
  final bool isBusy;
  final VoidCallback onBookSelected;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final Future<bool> Function((int, int) pages) onProgressSelected;
  final ValueChanged<int> onRatingSelected;
  final ValueChanged<String> onNoteSelected;
  final VoidCallback onRemove;
  final bool showShelfActions;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    elevation: AppSizes.libraryCardElevation,
    shadowColor: AppColors.charcoal.withValues(alpha: AppOpacity.subtle.value),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
      side: BorderSide(
        color: AppColors.borderGray.withValues(alpha: AppOpacity.muted.value),
      ),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: EdgeInsets.all(AppSpacing.small.value),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.small.value,
        children: [
          LibraryBookCardHeader(
            book: book,
            shelfLabel: book.shelf.displayName,
            shelfColor: book.shelf.displayColor,
            onBookSelected: onBookSelected,
          ),
          if (book.shelf == LibraryShelfStatus.reading)
            LibraryBookProgressSection(
              book: book,
              isBusy: isBusy,
              onProgressSelected: onProgressSelected,
            ),
          if (showShelfActions)
            LibraryBookCardActions(
              book: book,
              isBusy: isBusy,
              onShelfSelected: onShelfSelected,
              onRatingSelected: onRatingSelected,
              onNoteSelected: onNoteSelected,
              onRemove: onRemove,
            ),
        ],
      ),
    ),
  );
}
