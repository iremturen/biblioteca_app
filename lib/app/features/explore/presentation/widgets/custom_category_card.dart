import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_font_family.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_container_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_container.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomCategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;
  final VoidCallback? onTap;

  const CustomCategoryCard({
    super.key,
    required this.title,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    this.borderColor,
    this.onTap,
  });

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
          border: borderColor == null ? null : Border.all(color: borderColor!),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.medium.value),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomContainer(
                    model: CustomContainerModel(
                      width: AppSizes.categoryCardIconBoxSize,
                      height: AppSizes.categoryCardIconBoxSize,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: foregroundColor.withValues(
                          alpha: AppSizes.categoryCardIconBackgroundOpacity,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: CustomIcon(
                        model: CustomIconModel(
                          icon: icon,
                          size: AppSizes.categoryCardIconSize,
                          color: foregroundColor,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  CustomText(
                    model: CustomTextModel(
                      text: title,
                      style: const TextStyle(fontFamily: AppFontFamily.heading),
                      fontSize: AppFontSize.large.value,
                      fontWeight: AppFontWeight.bold.value,
                      color: foregroundColor,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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
