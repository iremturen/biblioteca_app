import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/liquid_glass_menu.dart';
import '../../domain/models/library_book.dart';
import '../library_shelf_presentation.dart';

class LibraryBookOptionsMenu extends StatelessWidget {
  const LibraryBookOptionsMenu({
    super.key,
    required this.isBusy,
    required this.onShelfSelected,
    required this.onRemove,
  });

  final bool isBusy;
  final ValueChanged<LibraryShelfStatus> onShelfSelected;
  final VoidCallback onRemove;

  static const double _menuWidth = AppSizes.libraryOptionsMenuWidth;

  @override
  Widget build(BuildContext context) => LiquidGlassMenu(
    menuWidth: _menuWidth,
    alignment: AlignmentDirectional.bottomEnd,
    alignmentOffset: const Offset(-_menuWidth, 0),
    menuChildren: [
      for (final shelf in LibraryShelfStatus.values)
        LiquidGlassMenuItem(
          label: shelf.displayName,
          onPressed: isBusy ? null : () => onShelfSelected(shelf),
        ),
      Divider(height: AppSpacing.small.value, color: AppColors.borderGray),
      LiquidGlassMenuItem(
        label: AppStrings.libraryRemoveBook,
        color: AppColors.terracotta,
        onPressed: isBusy ? null : onRemove,
      ),
    ],
    triggerBuilder: (context, controller) => IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(
        minWidth: AppSizes.libraryMenuButtonSize,
        minHeight: AppSizes.libraryMenuButtonSize,
      ),
      onPressed: isBusy
          ? null
          : () => controller.isOpen ? controller.close() : controller.open(),
      icon: Icon(
        CupertinoIcons.ellipsis_vertical,
        color: AppColors.charcoal,
        size: AppSpacing.large.value,
      ),
    ),
  );
}
