import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../cubit/auth_cubit.dart';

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
