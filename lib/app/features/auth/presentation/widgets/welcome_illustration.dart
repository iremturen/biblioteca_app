part of '../auth_presentation_imports.dart';

class WelcomeIllustration extends StatelessWidget {
  final double height;

  const WelcomeIllustration({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    final circleSize = height * AppSizes.welcomeIllustrationCircleFactor;
    final logoSize = height * AppSizes.welcomeTransparentLogoScale;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: AppSpacing.tiny.value,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            CustomContainer(
              model: CustomContainerModel(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.softSage, AppColors.searchField],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(
                        alpha: AppOpacity.subtle.value,
                      ),
                      blurRadius: AppFontSize.extraLarge.value,
                      offset: Offset(0, AppSpacing.compact.value),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              heightFactor: AppSizes.welcomeIllustrationVisibleFactor,
              child: Image.asset(
                AppAssets.appIcon,
                width: logoSize,
                height: logoSize,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
        CustomText(
          model: CustomTextModel(
            text: AppStrings.welcomeTitle,
            textAlign: TextAlign.center,
            fontSize: AppSizes.welcomeBrandDisplayFontSize,
            fontWeight: AppFontWeight.bold.value,
            style: const TextStyle(
              fontFamily: AppFontFamily.heading,
              fontStyle: FontStyle.italic,
            ),
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
