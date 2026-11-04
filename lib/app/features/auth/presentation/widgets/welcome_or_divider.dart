import 'package:flutter/material.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';

class WelcomeOrDivider extends StatelessWidget {
  const WelcomeOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: AppColors.borderGray.withValues(
              alpha: AppOpacity.muted.value,
            ),
            thickness: AppBorderWidth.normal.value,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.medium.value),
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.welcomeOr,
              fontSize: AppFontSize.small.value,
              fontWeight: AppFontWeight.medium.value,
              color: AppColors.warmGray.withValues(
                alpha: AppSizes.welcomeOrTextOpacity,
              ),
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: AppColors.borderGray.withValues(
              alpha: AppOpacity.muted.value,
            ),
            thickness: AppBorderWidth.normal.value,
          ),
        ),
      ],
    );
  }
}
