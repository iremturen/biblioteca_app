part of '../auth_presentation_imports.dart';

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
