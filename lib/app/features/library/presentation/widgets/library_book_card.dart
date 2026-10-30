import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    required this.onProgressSelected,
    required this.onRemove,
    this.showShelfActions = true,
  });

  final LibraryBook book;
  final bool isBusy;
  final VoidCallback onBookSelected;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final ValueChanged<(int, int)> onProgressSelected;
  final VoidCallback onRemove;
  final bool showShelfActions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final summary = book.book;
    final shelfColor = _shelfColor(book.shelf);
    final progressPercent = book.effectiveProgressPercent;
    final totalPages = book.totalPages;
    final pageProgressLabel = totalPages != null && totalPages > 0
        ? '${book.effectiveCurrentPage} / $totalPages ${AppStrings.libraryProgressPagesUnit}'
        : book.shelf == LibraryShelfStatus.finished
        ? AppStrings.libraryProgressFinished
        : AppStrings.libraryProgressPageCountNotSet;

    return Material(
      color: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
        side: BorderSide(color: AppColors.borderGray.withValues(alpha: 0.7)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.all(AppSpacing.small.value),
            child: SizedBox(
              width: AppSizes.libraryListCoverWidth,
              height: AppSizes.libraryListCoverHeight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.medium.value,
                ),
                child: InkWell(
                  onTap: onBookSelected,
                  child: summary.coverUrl == null
                      ? _CoverPlaceholder(theme: theme)
                      : CachedNetworkImage(
                          imageUrl: summary.coverUrl!,
                          fit: BoxFit.cover,
                          placeholder: (_, _) =>
                              _CoverPlaceholder(theme: theme),
                          errorWidget: (_, _, _) =>
                              _CoverPlaceholder(theme: theme),
                        ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.libraryListCardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.small.value,
                children: [
                  CustomText(
                    model: CustomTextModel(
                      text: summary.title,
                      maxLines: AppSizes.libraryBookTitleMaxLines,
                      overflow: TextOverflow.ellipsis,
                      fontSize: AppFontSize.medium.value,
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
                      fontSize: AppFontSize.regular.value,
                      color: AppColors.warmGray,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: CustomChip(
                      label: _shelfLabel(book.shelf),
                      backgroundColor: AppColors.white.withValues(alpha: 0.78),
                      textColor: shelfColor,
                      fontSize: AppFontSize.tiny,
                    ),
                  ),
                  InkWell(
                    onTap: isBusy ? null : () => _editProgress(context),
                    borderRadius: BorderRadius.circular(
                      AppBorderRadius.small.value,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppSpacing.tiny.value,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: AppSpacing.tiny.value,
                        children: [
                          Text(
                            pageProgressLabel,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.warmGray),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppBorderRadius.circular.value,
                            ),
                            child: LinearProgressIndicator(
                              value: progressPercent / 100,
                              minHeight: 7,
                              color: AppColors.primary,
                              backgroundColor: AppColors.searchField,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '$progressPercent${AppStrings.libraryProgressCompleted}',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: AppFontWeight.medium.value,
                                    ),
                              ),
                              if (showShelfActions)
                                Text(
                                  AppStrings.libraryProgressUpdate,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(color: AppColors.primary),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (showShelfActions)
                    Row(
                      children: [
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

  Future<void> _editProgress(BuildContext context) async {
    final currentPageController = TextEditingController(
      text: book.effectiveCurrentPage.toString(),
    );
    final totalPagesController = TextEditingController(
      text: book.totalPages?.toString() ?? '',
    );
    String? inputError;
    final newPages = await showDialog<(int, int)>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text(AppStrings.libraryProgressTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: currentPageController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: AppStrings.libraryProgressCurrentPage,
                  ),
                ),
                TextField(
                  controller: totalPagesController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: AppStrings.libraryProgressTotalPages,
                  ),
                ),
                if (inputError != null)
                  Padding(
                    padding: EdgeInsets.only(top: AppSpacing.small.value),
                    child: Text(
                      inputError!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.terracotta,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(AppStrings.libraryProgressCancel),
            ),
            FilledButton(
              onPressed: () {
                final currentPage = int.tryParse(currentPageController.text);
                final totalPages = int.tryParse(totalPagesController.text);
                if (currentPage == null ||
                    totalPages == null ||
                    totalPages <= 0 ||
                    currentPage < 0 ||
                    currentPage > totalPages) {
                  setDialogState(
                    () => inputError = AppStrings.libraryProgressInvalid,
                  );
                  return;
                }
                Navigator.of(context).pop((currentPage, totalPages));
              },
              child: const Text(AppStrings.libraryProgressSave),
            ),
          ],
        ),
      ),
    );
    currentPageController.dispose();
    totalPagesController.dispose();
    if (newPages != null) onProgressSelected(newPages);
  }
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
