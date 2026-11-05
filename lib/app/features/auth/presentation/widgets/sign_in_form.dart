import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_header.dart';
import '../cubit/auth_cubit.dart';
import 'auth_footer.dart';
import 'sign_in_fields.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({
    super.key,
    required this.onForgotPassword,
    required this.onSignUp,
  });

  final VoidCallback onForgotPassword;
  final VoidCallback onSignUp;

  void _submit(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    FocusScope.of(context).unfocus();
    if (!cubit.signInFormKey.currentState!.validate()) return;
    cubit.signIn(
      email: cubit.signInEmailController.text.trim(),
      password: cubit.signInPasswordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.large.value,
          0,
          AppSpacing.large.value,
          AppSpacing.large.value,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight - AppSpacing.large.value,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.authFormMaxWidth,
              ),
              child: Form(
                key: cubit.signInFormKey,
                child: Column(
                  spacing: AppSpacing.large.value,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const CustomHeader(
                      title: AppStrings.signInTitle,
                      subtitle: AppStrings.signInSubtitle,
                      alignment: TextAlign.center,
                    ),
                    SignInFields(
                      emailController: cubit.signInEmailController,
                      passwordController: cubit.signInPasswordController,
                      onPasswordSubmitted: (_) => _submit(context),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomTextButton(
                        model: CustomTextButtonModel(
                          text: AppStrings.forgotPassword,
                          onPressed: onForgotPassword,
                          fontSize: AppFontSize.small.value,
                          fontWeight: AppFontWeight.medium.value,
                        ),
                      ),
                    ),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) => CustomButton(
                        model: CustomButtonModel(
                          text: AppStrings.signIn,
                          onPressed: () => _submit(context),
                          backgroundColor: AppColors.terracotta,
                          foregroundColor: AppColors.white,
                          height: AppSizes.buttonHeight,
                          isExpanded: true,
                          isLoading: state.isLoading,
                        ),
                      ),
                    ),
                    AuthFooter(
                      question: AppStrings.dontHaveAccount,
                      actionText: AppStrings.signUp,
                      onPressed: onSignUp,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
