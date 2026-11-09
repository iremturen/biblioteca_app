part of '../explore_presentation_imports.dart';

class CustomCategoryCard extends StatelessWidget {
  const CustomCategoryCard({
    super.key,
    required this.title,
    required this.icon,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppBorderRadius.extraLarge.value);

    return CustomContainer(
      model: CustomContainerModel(
        height: AppSizes.categoryCardHeight,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: radius,
          border: <bool, Border?>{
            true: null,
            false: Border.all(color: borderColor ?? Colors.transparent),
          }[borderColor == null],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.medium.value),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomRight,
                    child: CustomIcon(
                      model: CustomIconModel(
                        icon: icon,
                        size: AppSizes.categoryCardIllustrationSize,
                        color: textColor.withValues(
                          alpha: AppOpacity.subtle.value,
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: CustomText(
                      model: CustomTextModel(
                        text: title,
                        style: const TextStyle(
                          fontFamily: AppFontFamily.heading,
                        ),
                        fontSize: AppFontSize.medium.value,
                        fontWeight: AppFontWeight.bold.value,
                        color: textColor,
                        maxLines: AppSizes.exploreCategoryTitleMaxLines,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
