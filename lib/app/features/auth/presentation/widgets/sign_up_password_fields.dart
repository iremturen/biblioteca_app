part of '../auth_presentation_imports.dart';

class SignUpPasswordFields extends StatelessWidget {
  const SignUpPasswordFields({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.onSubmitted,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.large.value,
      children: [
        AuthPasswordField(
          controller: passwordController,
          label: AppStrings.password,
          hint: AppStrings.passwordHint,
          validator: FormValidators.validatePassword,
          textInputAction: TextInputAction.next,
        ),
        AuthPasswordField(
          controller: confirmPasswordController,
          label: AppStrings.confirmPassword,
          hint: AppStrings.confirmPasswordHint,
          isConfirm: true,
          validator: (value) => FormValidators.validateConfirmPassword(
            value,
            passwordController.text,
          ),
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => onSubmitted(),
        ),
      ],
    );
  }
}
