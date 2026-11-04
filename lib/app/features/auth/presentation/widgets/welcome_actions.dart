import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'welcome_or_divider.dart';

class WelcomeActions extends StatelessWidget {
  const WelcomeActions({
    super.key,
    required this.onSignUp,
    required this.onSignIn,
  });

  final VoidCallback onSignUp;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final buttonTextStyle = TextStyle(
      fontSize: AppFontSize.medium.value,
      fontWeight: AppFontWeight.medium.value,
    );

    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.extraLarge.value),
      child: Column(
        spacing: AppSpacing.compact.value,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomButton(
            model: CustomButtonModel(
              text: AppStrings.signUp,
              height: AppSizes.buttonHeight,
              isExpanded: true,
              borderRadius: BorderRadius.circular(
                AppBorderRadius.extraLarge.value,
              ),
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
              textStyle: buttonTextStyle,
              onPressed: onSignUp,
            ),
          ),
          CustomButton(
            model: CustomButtonModel(
              text: AppStrings.signIn,
              height: AppSizes.buttonHeight,
              isExpanded: true,
              borderRadius: BorderRadius.circular(
                AppBorderRadius.extraLarge.value,
              ),
              backgroundColor: AppColors.white,
              foregroundColor: colorScheme.primary,
              side: const BorderSide(color: AppColors.borderGray),
              textStyle: buttonTextStyle,
              onPressed: onSignIn,
            ),
          ),
          const WelcomeOrDivider(),
          CustomButton(
            model: CustomButtonModel(
              text: AppStrings.welcomeGoogleSignIn,
              icon: Icons.g_mobiledata,
              height: AppSizes.buttonHeight,
              isExpanded: true,
              borderRadius: BorderRadius.circular(
                AppBorderRadius.extraLarge.value,
              ),
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.charcoal,
              side: const BorderSide(color: AppColors.borderGray),
              textStyle: buttonTextStyle,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
