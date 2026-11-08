part of 'common_widgets_imports.dart';

class AppDialogShell extends StatelessWidget {
  const AppDialogShell({
    super.key,
    required this.children,
    this.maxWidth = AppSizes.dialogMaxWidth,
    this.onClose,
  });

  final List<Widget> children;
  final double maxWidth;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: Colors.transparent,
    insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
    child: SingleChildScrollView(
      child: CustomContainer(
        model: CustomContainerModel(
          constraints: BoxConstraints(maxWidth: maxWidth),
          padding: EdgeInsets.all(AppSpacing.large.value),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(
              AppBorderRadius.extraLarge.value,
            ),
            border: Border.all(
              color: AppColors.borderGray.withValues(
                alpha: AppOpacity.strong.value,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.charcoal.withValues(
                  alpha: AppOpacity.subtle.value,
                ),
                blurRadius: AppSpacing.large.value,
                offset: Offset(0, AppSpacing.compact.value),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Spacer(),
                  CustomIcon(
                    model: CustomIconModel(
                      icon: Icons.close_rounded,
                      tooltip: AppStrings.close,
                      color: AppColors.warmGray,
                      onPressed: onClose ?? () => Navigator.of(context).pop(),
                    ),
                  ),
                ],
              ),
              ...children,
            ],
          ),
        ),
      ),
    ),
  );
}
