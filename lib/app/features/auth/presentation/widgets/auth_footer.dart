import 'package:flutter/material.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({
    super.key,
    required this.question,
    required this.actionText,
    required this.onPressed,
  });

  final String question;
  final String actionText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.extraSmall.value,
      children: [
        CustomText(
          model: CustomTextModel(
            text: question,
            fontSize: AppFontSize.small.value,
            color: colorScheme.onSurface.withValues(
              alpha: AppOpacity.muted.value,
            ),
          ),
        ),
        CustomTextButton(
          model: CustomTextButtonModel(
            text: actionText,
            onPressed: onPressed,
            fontSize: AppFontSize.small.value,
            fontWeight: AppFontWeight.bold.value,
            isCompact: true,
          ),
        ),
      ],
    );
  }
}
