part of '../../profile_presentation_imports.dart';

class _AvatarUploadOverlay extends StatelessWidget {
  const _AvatarUploadOverlay();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.charcoal.withValues(alpha: AppSizes.profileScrimOpacity),
    ),
    child: Center(
      child: CustomLoading(
        model: CustomLoadingModel(
          size: AppLoadingSize.medium.value,
          color: AppColors.white,
        ),
      ),
    ),
  );
}

class _AvatarCameraBadge extends StatelessWidget {
  const _AvatarCameraBadge();

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      width: AppLoadingSize.medium.value,
      height: AppLoadingSize.medium.value,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.terracotta,
        border: Border.all(
          color: AppColors.background,
          width: AppBorderWidth.thick.value,
        ),
      ),
      child: CustomIcon(
        model: CustomIconModel(
          icon: CupertinoIcons.camera_fill,
          size: AppFontSize.medium.value,
          color: AppColors.white,
        ),
      ),
    ),
  );
}
