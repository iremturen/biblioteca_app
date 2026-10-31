import 'package:flutter/material.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_assets.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({
    super.key,
    required this.onSignUp,
    required this.onSignIn,
  });

  final VoidCallback onSignUp;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final padding = MediaQuery.paddingOf(context);
    final buttonTextStyle = TextStyle(
      fontSize: AppFontSize.medium.value,
      fontWeight: AppFontWeight.medium.value,
    );
    final buttonShape = BorderRadius.circular(AppSizes.welcomeButtonRadius);
    final termsStyle = TextStyle(
      color: colorScheme.onSurface.withValues(alpha: 0.6),
    );
    final linkStyle = termsStyle.copyWith(
      decoration: TextDecoration.underline,
      color: colorScheme.primary,
      decorationColor: colorScheme.primary,
    );

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                children: [
                  CustomContainer(
                    model: CustomContainerModel(
                      width: double.infinity,
                      height:
                          constraints.maxHeight *
                          AppSizes.welcomeHeroHeightFactor,
                      padding: EdgeInsets.only(top: padding.top),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.softSage,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(AppSizes.welcomeHeroRadius),
                        ),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              AppAssets.appIcon,
                              width: AppSizes.welcomeLogoSize,
                              height: AppSizes.welcomeLogoSize,
                              fit: BoxFit.contain,
                            ),
                            CustomText(
                              model: CustomTextModel(
                                text: AppStrings.welcomeTitle,
                                fontSize: AppSizes.welcomeBrandFontSize,
                                fontWeight: AppFontWeight.bold.value,
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                ),
                                color: colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSizes.pagePadding,
                      AppSizes.spacingLarge,
                      AppSizes.pagePadding,
                      padding.bottom + AppSizes.pagePadding,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppSizes.welcomeContentMaxWidth,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: AppSizes.spacingSmall,
                          children: [
                            CustomButton(
                              model: CustomButtonModel(
                                text: AppStrings.signIn,
                                height: AppSizes.buttonHeight,
                                isExpanded: true,
                                borderRadius: buttonShape,
                                backgroundColor: colorScheme.primary,
                                foregroundColor: colorScheme.onPrimary,
                                textStyle: buttonTextStyle,
                                onPressed: onSignIn,
                              ),
                            ),
                            CustomButton(
                              model: CustomButtonModel(
                                text: AppStrings.signUp,
                                height: AppSizes.buttonHeight,
                                isExpanded: true,
                                borderRadius: buttonShape,
                                backgroundColor: AppColors.white,
                                foregroundColor: colorScheme.primary,
                                side: BorderSide(
                                  color: colorScheme.primary,
                                  width: AppSizes.welcomeBorderWidth,
                                ),
                                textStyle: buttonTextStyle,
                                onPressed: onSignUp,
                              ),
                            ),
                            CustomText(
                              model: CustomTextModel(
                                spans: [
                                  const TextSpan(
                                    text: AppStrings.welcomeTermsPrefix,
                                  ),
                                  TextSpan(
                                    text: AppStrings.welcomeTerms,
                                    style: linkStyle,
                                  ),
                                  const TextSpan(
                                    text: AppStrings.welcomeTermsJoin,
                                  ),
                                  TextSpan(
                                    text: AppStrings.welcomePrivacy,
                                    style: linkStyle,
                                  ),
                                  const TextSpan(
                                    text: AppStrings.welcomeTermsSuffix,
                                  ),
                                ],
                                textAlign: TextAlign.center,
                                fontSize: AppSizes.welcomeTermsFontSize,
                                height: AppSizes.onboardingSubtitleLineHeight,
                                style: termsStyle,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
