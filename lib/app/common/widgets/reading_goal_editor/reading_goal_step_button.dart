part of '../common_widgets_imports.dart';

class ReadingGoalStepButton extends StatelessWidget {
  const ReadingGoalStepButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.enabled,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: GestureDetector(
      onTap: <bool, VoidCallback?>{true: onPressed, false: null}[enabled],
      child: CustomContainer(
        model: CustomContainerModel(
          width: AppLoadingSize.large.value,
          height: AppLoadingSize.large.value,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: <bool, Color>{
              true: AppColors.softSage,
              false: AppColors.searchField,
            }[enabled]!,
            shape: BoxShape.circle,
          ),
          child: CustomIcon(
            model: CustomIconModel(
              icon: icon,
              size: AppFontSize.large.value,
              color: <bool, Color>{
                true: AppColors.primary,
                false: AppColors.warmGray,
              }[enabled]!,
            ),
          ),
        ),
      ),
    ),
  );
}
