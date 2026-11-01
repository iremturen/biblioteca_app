import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../common/constants/app_colors.dart';
import '../cubit/password_visibility_cubit.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      spacing: AppSpacing.compact.value,
      children: [
        CustomText(
          model: CustomTextModel(
            text: title,
            textAlign: TextAlign.center,
            fontSize: AppFontSize.extraLarge.value,
            fontWeight: AppFontWeight.bold.value,
            color: colorScheme.onSurface,
          ),
        ),
        CustomText(
          model: CustomTextModel(
            text: subtitle,
            textAlign: TextAlign.center,
            fontSize: AppFontSize.medium.value,
            color: colorScheme.onSurface.withValues(
              alpha: AppOpacity.muted.value,
            ),
          ),
        ),
      ],
    );
  }
}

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
    final cubit = context.read<PasswordVisibilityCubit>();

    return BlocBuilder<PasswordVisibilityCubit, PasswordVisibilityState>(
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
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: CustomText(
            model: CustomTextModel(
              text: actionText,
              fontSize: AppFontSize.small.value,
              fontWeight: AppFontWeight.bold.value,
              color: colorScheme.primary,
              style: const TextStyle(decoration: TextDecoration.underline),
            ),
          ),
        ),
      ],
    );
  }
}
