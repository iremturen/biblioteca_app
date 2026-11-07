part of '../auth_presentation_imports.dart';

class AuthPasswordField extends StatelessWidget {
  const AuthPasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.validator,
    this.isConfirm = false,
    this.textInputAction,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final String? Function(String?) validator;
  final bool isConfirm;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final visible = isConfirm
            ? state.confirmPasswordVisible
            : state.passwordVisible;

        return CustomTextField(
          model: CustomTextFieldModel(
            controller: controller,
            label: label,
            hint: hint,
            obscureText: !visible,
            textInputAction: textInputAction,
            onSubmitted: onSubmitted,
            fillColor: AppColors.white,
            prefixIcon: const CustomIcon(
              model: CustomIconModel(icon: CupertinoIcons.lock),
            ),
            suffixIcon: CustomIcon(
              model: CustomIconModel(
                icon: visible ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                onPressed: isConfirm
                    ? cubit.toggleConfirmPasswordVisibility
                    : cubit.togglePasswordVisibility,
              ),
            ),
            validator: validator,
          ),
        );
      },
    );
  }
}
