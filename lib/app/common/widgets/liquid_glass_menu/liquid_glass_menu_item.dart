part of '../common_widgets_imports.dart';

/// Cam menü içinde ikonlu veya metinli bir eylem satırı sunar.
class LiquidGlassMenuItem extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;

  const LiquidGlassMenuItem({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color = AppColors.charcoal,
  });

  @override
  Widget build(BuildContext context) => MenuItemButton(
    onPressed: onPressed,
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size.fromHeight(AppSizes.menuItemHeight),
      ),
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
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        ),
      ),
    ),
    child: Row(
      spacing: AppSpacing.small.value,
      children: [
        CustomIcon(
          model: CustomIconModel(icon: icon, size: AppFontSize.medium.value),
        ),
        Expanded(
          child: CustomText(
            model: CustomTextModel(
              text: label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              color: color,
              fontSize: AppFontSize.regular.value,
              fontWeight: AppFontWeight.medium.value,
            ),
          ),
        ),
      ],
    ),
  );
}
