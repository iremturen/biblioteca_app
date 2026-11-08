part of '../auth_presentation_imports.dart';

class WelcomeTerms extends StatefulWidget {
  const WelcomeTerms({super.key});

  @override
  State<WelcomeTerms> createState() => _WelcomeTermsState();
}

class _WelcomeTermsState extends State<WelcomeTerms> {
  final _termsRecognizer = TapGestureRecognizer();
  final _privacyRecognizer = TapGestureRecognizer();

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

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
    _termsRecognizer.onTap = () => context.push(AppRoutes.termsOfUse);
    _privacyRecognizer.onTap = () => context.push(AppRoutes.privacyPolicy);

    return CustomText(
      model: CustomTextModel(
        spans: [
          const TextSpan(text: AppStrings.welcomeTermsPrefix),
          TextSpan(
            text: AppStrings.welcomeTerms,
            style: linkStyle,
            recognizer: _termsRecognizer,
          ),
          const TextSpan(text: AppStrings.welcomeTermsJoin),
          TextSpan(
            text: AppStrings.welcomePrivacy,
            style: linkStyle,
            recognizer: _privacyRecognizer,
          ),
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
