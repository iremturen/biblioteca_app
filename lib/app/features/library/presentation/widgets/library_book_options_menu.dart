part of '../library_presentation_imports.dart';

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
          onPressed: libraryActionCallback(
            isBusy,
            () => onShelfSelected(shelf),
          ),
        ),
      Divider(height: AppSpacing.small.value, color: AppColors.borderGray),
      LiquidGlassMenuItem(
        label: AppStrings.libraryRemoveBook,
        color: AppColors.terracotta,
        onPressed: libraryActionCallback(isBusy, onRemove),
      ),
    ],
    triggerBuilder: (context, controller) => IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(
        minWidth: AppSizes.libraryMenuButtonSize,
        minHeight: AppSizes.libraryMenuButtonSize,
      ),
      onPressed: libraryActionCallback(
        isBusy,
        <bool, VoidCallback>{
          true: controller.close,
          false: controller.open,
        }[controller.isOpen]!,
      ),
      icon: Icon(
        CupertinoIcons.ellipsis_vertical,
        color: AppColors.charcoal,
        size: AppSpacing.large.value,
      ),
    ),
  );
}
