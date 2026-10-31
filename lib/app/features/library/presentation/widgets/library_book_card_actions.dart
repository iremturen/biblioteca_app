import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/library_book.dart';
import 'library_book_dialog.dart';

class LibraryBookCardActions extends StatelessWidget {
  const LibraryBookCardActions({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onShelfSelected,
    required this.onRatingSelected,
    required this.onRemove,
  });

  final LibraryBook book;
  final bool isBusy;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final ValueChanged<int> onRatingSelected;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.tiny.value,
    children: [
      if (book.shelf == LibraryShelfStatus.wantToRead)
        Expanded(
          child: _CardActionButton(
            label: AppStrings.libraryStartReading,
            onPressed: isBusy
                ? null
                : () => onShelfSelected(LibraryShelfStatus.reading),
          ),
        ),
      if (book.shelf == LibraryShelfStatus.reading)
        Expanded(
          child: _CardActionButton(
            label: AppStrings.libraryFinishBook,
            onPressed: isBusy
                ? null
                : () => onShelfSelected(LibraryShelfStatus.finished),
          ),
        ),
      if (book.shelf == LibraryShelfStatus.finished)
        Expanded(
          child: _CardActionButton(
            label: AppStrings.libraryRateBook,
            icon: Icons.star_outline_rounded,
            onPressed: isBusy ? null : () => _rateBook(context),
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
    final rating = await LibraryBookDialog.showRating(
      context,
      rating: book.rating,
    );
    if (rating != null) onRatingSelected(rating);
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
          Text(label),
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

  @override
  Widget build(BuildContext context) => MenuAnchor(
    style: const MenuStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.transparent),
      shadowColor: WidgetStatePropertyAll(Colors.transparent),
      elevation: WidgetStatePropertyAll(0),
      padding: WidgetStatePropertyAll(EdgeInsets.zero),
    ),
    menuChildren: [
      DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
          border: Border.all(
            color: AppColors.borderGray.withValues(alpha: 0.8),
            width: 0.8,
          ),
        ),
        child: LiquidGlassLite(
          shape: LiquidGlassShape.continuousRoundedRectangle(
            cornerRadius: AppBorderRadius.extraLarge.value,
          ),
          specular: const LiquidGlassLight.specular(
            thickness: 6,
            intensity: 1.35,
            color: Colors.white,
          ),
          glow: const LiquidGlassLight.glow(
            thickness: 12,
            intensity: 0.7,
            color: Colors.white,
          ),
          borderAlpha: 0.9,
          blur: 18,
          magnification: 1.04,
          color: const Color(0x99FCFBF7),
          child: SizedBox(
            width: 208,
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.tiny.value),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final shelf in LibraryShelfStatus.values)
                    _ShelfMenuButton(
                      label: _shelfLabel(shelf),
                      onPressed: isBusy ? null : () => onShelfSelected(shelf),
                    ),
                  const Divider(height: 8, color: AppColors.borderGray),
                  _ShelfMenuButton(
                    label: AppStrings.libraryRemoveBook,
                    color: AppColors.terracotta,
                    onPressed: isBusy ? null : onRemove,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
    builder: (context, controller, child) => IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
      onPressed: isBusy
          ? null
          : () => controller.isOpen ? controller.close() : controller.open(),
      icon: const Icon(
        Icons.more_vert_rounded,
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

class _ShelfMenuButton extends StatelessWidget {
  const _ShelfMenuButton({
    required this.label,
    required this.onPressed,
    this.color = AppColors.charcoal,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) => MenuItemButton(
    onPressed: onPressed,
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(38)),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
      ),
      foregroundColor: WidgetStatePropertyAll(color),
      textStyle: WidgetStatePropertyAll(
        Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: AppFontSize.regular.value,
          fontWeight: AppFontWeight.medium.value,
        ),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    child: Align(alignment: Alignment.centerLeft, child: Text(label)),
  );
}
