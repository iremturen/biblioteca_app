part of '../auth_presentation_imports.dart';

class WelcomeTerms extends StatelessWidget {
  const WelcomeTerms({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final baseColor = colorScheme.onSurface.withValues(
      alpha: AppSizes.welcomeTermsOpacity,
    );
    final linkColor = colorScheme.primary;
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        _text(AppStrings.welcomeTermsPrefix, baseColor),
        _link(
          context,
          AppStrings.welcomeTerms,
          AppRoutes.termsOfUse,
          linkColor,
        ),
        _text(AppStrings.welcomeTermsJoin, baseColor),
        _link(
          context,
          AppStrings.welcomePrivacy,
          AppRoutes.privacyPolicy,
          linkColor,
        ),
        _text(AppStrings.welcomeTermsSuffix, baseColor),
      ],
    );
  }

  Widget _text(String value, Color color) => CustomText(
    model: CustomTextModel(
      text: value,
      fontSize: AppFontSize.small.value,
      color: color,
      height: AppSizes.onboardingSubtitleLineHeight,
    ),
  );

  Widget _link(BuildContext context, String label, String route, Color color) =>
      Semantics(
        link: true,
        child: GestureDetector(
          onTap: () => context.push(route),
          child: CustomText(
            model: CustomTextModel(
              text: label,
              fontSize: AppFontSize.small.value,
              color: color,
              height: AppSizes.onboardingSubtitleLineHeight,
              style: TextStyle(
                decoration: TextDecoration.underline,
                decorationColor: color,
              ),
            ),
          ),
        ),
      );
}
