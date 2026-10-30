import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../domain/models/library_book.dart';

class LibraryBookCard extends StatelessWidget {
  const LibraryBookCard({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onBookSelected,
    required this.onShelfSelected,
    required this.onRemove,
  });

  final LibraryBook book;
  final bool isBusy;
  final VoidCallback onBookSelected;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final summary = book.book;
    final shelfColor = _shelfColor(book.shelf);

    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        side: const BorderSide(color: AppColors.borderGray),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(
            width: AppSizes.libraryListCoverWidth,
            height: AppSizes.libraryListCoverHeight,
            child: InkWell(
              onTap: onBookSelected,
              child: summary.coverUrl == null
                  ? _CoverPlaceholder(theme: theme)
                  : CachedNetworkImage(
                      imageUrl: summary.coverUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => _CoverPlaceholder(theme: theme),
                      errorWidget: (_, _, _) => _CoverPlaceholder(theme: theme),
                    ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.libraryListCardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.tiny.value,
                children: [
                  CustomText(
                    model: CustomTextModel(
                      text: summary.title,
                      maxLines: AppSizes.libraryBookTitleMaxLines,
                      overflow: TextOverflow.ellipsis,
                      fontSize: AppFontSize.regular.value,
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
                  CustomText(
                    model: CustomTextModel(
                      text: summary.authorNames.isEmpty
                          ? AppStrings.exploreUnknownAuthor
                          : summary.authorNames.join(', '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontSize: AppFontSize.small.value,
                      color: AppColors.warmGray,
                    ),
                  ),
                  Row(
                    children: [
                      CustomChip(
                        label: _shelfLabel(book.shelf),
                        backgroundColor: shelfColor.withValues(alpha: 0.12),
                        textColor: shelfColor,
                        fontSize: AppFontSize.tiny,
                      ),
                      const Spacer(),
                      _BookOptionsMenu(
                        isBusy: isBusy,
                        onShelfSelected: onShelfSelected,
                        onRemove: onRemove,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _shelfLabel(LibraryShelfStatus shelf) => switch (shelf) {
    LibraryShelfStatus.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading => AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished => AppStrings.libraryShelfFinished,
  };

  Color _shelfColor(LibraryShelfStatus shelf) => switch (shelf) {
    LibraryShelfStatus.wantToRead => AppColors.warmBrown,
    LibraryShelfStatus.reading => AppColors.primary,
    LibraryShelfStatus.finished => AppColors.mustardGold,
  };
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

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        border: Border.all(color: AppColors.borderGray),
      ),
      alignment: Alignment.center,
      child: CustomIcon(
        model: CustomIconModel(
          icon: Icons.menu_book_rounded,
          size: AppSizes.exploreTrendingPlaceholderIconSize,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}
