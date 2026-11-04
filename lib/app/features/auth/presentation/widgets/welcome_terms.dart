import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';

class WelcomeTerms extends StatelessWidget {
  const WelcomeTerms({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final termsStyle = TextStyle(
      color: colorScheme.onSurface.withValues(
        alpha: AppSizes.welcomeTermsOpacity,
      ),
    );
    final linkStyle = termsStyle.copyWith(
      decoration: TextDecoration.underline,
      color: colorScheme.primary,
      decorationColor: colorScheme.primary,
    );

    return CustomText(
      model: CustomTextModel(
        spans: [
          const TextSpan(text: AppStrings.welcomeTermsPrefix),
          TextSpan(text: AppStrings.welcomeTerms, style: linkStyle),
          const TextSpan(text: AppStrings.welcomeTermsJoin),
          TextSpan(text: AppStrings.welcomePrivacy, style: linkStyle),
          const TextSpan(text: AppStrings.welcomeTermsSuffix),
        ],
        textAlign: TextAlign.center,
        fontSize: AppFontSize.small.value,
        height: AppSizes.onboardingSubtitleLineHeight,
        style: termsStyle,
      ),
    );
  }
}
