import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/auth_cubit.dart';
import 'auth_footer.dart';
import 'sign_up_password_fields.dart';
import 'sign_up_text_fields.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    required this.usernameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.onSubmit,
    required this.onSignIn,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController usernameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onSubmit;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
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
                key: formKey,
                child: Column(
                  spacing: AppSpacing.medium.value,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SignUpTextFields(
                      firstNameController: firstNameController,
                      lastNameController: lastNameController,
                      usernameController: usernameController,
                      emailController: emailController,
                    ),
                    SignUpPasswordFields(
                      passwordController: passwordController,
                      confirmPasswordController: confirmPasswordController,
                      onSubmitted: onSubmit,
                    ),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) => CustomButton(
                        model: CustomButtonModel(
                          text: AppStrings.signUp,
                          onPressed: onSubmit,
                          backgroundColor: AppColors.terracotta,
                          foregroundColor: AppColors.white,
                          height: AppSizes.buttonHeight,
                          isExpanded: true,
                          isLoading: state.isLoading,
                        ),
                      ),
                    ),
                    AuthFooter(
                      question: AppStrings.alreadyHaveAccount,
                      actionText: AppStrings.signIn,
                      onPressed: onSignIn,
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
