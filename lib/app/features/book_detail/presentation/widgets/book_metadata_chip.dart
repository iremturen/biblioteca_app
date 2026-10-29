import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';

class BookMetadataChip extends StatelessWidget {
  const BookMetadataChip({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.onTap,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppBorderRadius.circular.value);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: CustomContainer(
          model: CustomContainerModel(
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: radius,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.small.value,
              vertical: AppSpacing.tiny.value,
            ),
            child: CustomText(
              model: CustomTextModel(
                text: label,
                fontSize: AppFontSize.tiny.value,
                fontWeight: AppFontWeight.medium.value,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
