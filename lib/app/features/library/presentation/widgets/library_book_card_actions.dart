import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/liquid_glass_menu.dart';
import '../../domain/models/library_book.dart';
import '../../../review/presentation/widgets/book_note_dialog.dart';
import '../../../review/presentation/widgets/book_rating_dialog.dart';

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
      if (book.shelf == LibraryShelfStatus.wantToRead)
        Expanded(
          child: _CardActionButton(
            label: AppStrings.libraryStartReading,
            icon: CupertinoIcons.book,
            onPressed: isBusy
                ? null
                : () => onShelfSelected(LibraryShelfStatus.reading),
          ),
        ),
      if (book.shelf == LibraryShelfStatus.reading)
        Expanded(
          child: _CardActionButton(
            label: AppStrings.libraryFinishBook,
            icon: CupertinoIcons.checkmark_seal,
            onPressed: isBusy
                ? null
                : () => onShelfSelected(LibraryShelfStatus.finished),
          ),
        ),
      if (book.shelf == LibraryShelfStatus.reading)
        Expanded(
          child: _CardActionButton(
            label: _noteActionLabel,
            icon: book.note?.trim().isNotEmpty == true
                ? CupertinoIcons.pencil
                : CupertinoIcons.doc_text,
            onPressed: isBusy ? null : () => _editNote(context),
          ),
        ),
      if (book.shelf == LibraryShelfStatus.finished)
        Expanded(
          child: _CardActionButton(
            label: AppStrings.libraryRateBook,
            icon: CupertinoIcons.star,
            onPressed: isBusy ? null : () => _rateBook(context),
          ),
        ),
      if (book.shelf == LibraryShelfStatus.finished)
        Expanded(
          child: _CardActionButton(
            label: _noteActionLabel,
            icon: book.note?.trim().isNotEmpty == true
                ? CupertinoIcons.pencil
                : CupertinoIcons.doc_text,
            onPressed: isBusy ? null : () => _editNote(context),
          ),
        ),
      _BookOptionsMenu(
        isBusy: isBusy,
        onShelfSelected: onShelfSelected,
        onRemove: onRemove,
      ),
    ],
  );

  Future<void> _rateBook(BuildContext context) async {
    final rating = await BookRatingDialog.show(
      context,
      rating: book.rating,
      bookTitle: book.book.title,
    );
    if (rating != null) onRatingSelected(rating);
  }

  String get _noteActionLabel => book.note?.trim().isNotEmpty == true
      ? AppStrings.libraryEditNote
      : AppStrings.libraryAddNote;

  Future<void> _editNote(BuildContext context) async {
    final note = await BookNoteDialog.show(
      context,
      bookTitle: book.book.title,
      note: book.note,
    );
    if (note != null) onNoteSelected(note);
  }
}

class _CardActionButton extends StatelessWidget {
  const _CardActionButton({
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(40),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18),
            SizedBox(width: AppSpacing.tiny.value),
          ],
          CustomText(model: CustomTextModel(text: label)),
        ],
      ),
    ),
  );
}

class _BookOptionsMenu extends StatelessWidget {
  const _BookOptionsMenu({
    required this.isBusy,
    required this.onShelfSelected,
    required this.onRemove,
  });

  final bool isBusy;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final VoidCallback onRemove;

  static const double _menuWidth = 208;

  @override
  Widget build(BuildContext context) => LiquidGlassMenu(
    menuWidth: _menuWidth,
    alignment: AlignmentDirectional.bottomEnd,
    alignmentOffset: const Offset(-_menuWidth, 0),
    menuChildren: [
      for (final shelf in LibraryShelfStatus.values)
        LiquidGlassMenuItem(
          label: _shelfLabel(shelf),
          onPressed: isBusy ? null : () => onShelfSelected(shelf),
        ),
      const Divider(height: 8, color: AppColors.borderGray),
      LiquidGlassMenuItem(
        label: AppStrings.libraryRemoveBook,
        color: AppColors.terracotta,
        onPressed: isBusy ? null : onRemove,
      ),
    ],
    triggerBuilder: (context, controller) => IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
      onPressed: isBusy
          ? null
          : () => controller.isOpen ? controller.close() : controller.open(),
      icon: const Icon(
        CupertinoIcons.ellipsis_vertical,
        color: AppColors.charcoal,
        size: 24,
      ),
    ),
  );

  static String _shelfLabel(LibraryShelfStatus shelf) => switch (shelf) {
    LibraryShelfStatus.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading => AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished => AppStrings.libraryShelfFinished,
  };
}
