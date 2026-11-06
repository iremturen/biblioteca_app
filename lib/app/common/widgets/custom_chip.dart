import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';

/// Seçilebilir veya bilgi amaçlı küçük etiket görünümü sunar.
class CustomChip extends StatelessWidget {
  const CustomChip({
    super.key,
    required this.label,
    this.onTap,
    this.backgroundColor = AppColors.softSage,
    this.textColor = AppColors.primary,
    this.borderColor,
    this.leadingIcon,
    this.trailingIcon,
    this.fontSize = AppFontSize.small,
    this.fontWeight = AppFontWeight.medium,
    this.padding,
  });

  final String label;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final AppFontSize fontSize;
  final AppFontWeight fontWeight;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppBorderRadius.circular.value);
    return Material(
      color: backgroundColor,
      shape: StadiumBorder(
        side: <bool, BorderSide>{
          true: BorderSide.none,
          false: BorderSide(color: borderColor ?? Colors.transparent),
        }[borderColor == null]!,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding:
              padding ??
              EdgeInsets.symmetric(
                horizontal: AppSpacing.small.value,
                vertical: AppSpacing.tiny.value,
              ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final labelText = CustomText(
                model: CustomTextModel(
                  text: label,
                  fontSize: fontSize.value,
                  fontWeight: fontWeight.value,
                  color: textColor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              );
              return Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.small.value,
                children: [
                  if (leadingIcon != null)
                    Icon(
                      leadingIcon,
                      size: AppFontSize.small.value,
                      color: textColor,
                    ),
                  <bool, Widget>{
                    true: Flexible(child: labelText),
                    false: labelText,
                  }[constraints.maxWidth.isFinite]!,
                  if (trailingIcon != null)
                    Icon(
                      trailingIcon,
                      size: AppFontSize.small.value,
                      color: textColor,
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
