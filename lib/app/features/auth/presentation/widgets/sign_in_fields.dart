part of '../auth_presentation_imports.dart';

class SignInFields extends StatelessWidget {
  const SignInFields({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.onPasswordSubmitted,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final ValueChanged<String> onPasswordSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.large.value,
      children: [
        CustomTextField(
          model: CustomTextFieldModel(
            controller: emailController,
            label: AppStrings.email,
            hint: AppStrings.emailHint,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            fillColor: AppColors.white,
            prefixIcon: const CustomIcon(
              model: CustomIconModel(icon: CupertinoIcons.mail),
            ),
            validator: FormValidators.validateEmail,
          ),
        ),
        AuthPasswordField(
          controller: passwordController,
          label: AppStrings.password,
          hint: AppStrings.passwordHint,
          validator: FormValidators.validateSignInPassword,
          textInputAction: TextInputAction.done,
          onSubmitted: onPasswordSubmitted,
        ),
      ],
    );
  }
}
