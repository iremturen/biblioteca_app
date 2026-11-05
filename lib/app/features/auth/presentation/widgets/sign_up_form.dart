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
  const SignUpForm({super.key, required this.onSignIn});

  final VoidCallback onSignIn;

  void _submit(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    FocusScope.of(context).unfocus();
    if (!cubit.signUpFormKey.currentState!.validate()) return;
    cubit.signUp(
      firstName: cubit.signUpFirstNameController.text,
      lastName: cubit.signUpLastNameController.text,
      username: cubit.signUpUsernameController.text,
      email: cubit.signUpEmailController.text,
      password: cubit.signUpPasswordController.text,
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
                key: cubit.signUpFormKey,
                child: Column(
                  spacing: AppSpacing.medium.value,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SignUpTextFields(
                      firstNameController: cubit.signUpFirstNameController,
                      lastNameController: cubit.signUpLastNameController,
                      usernameController: cubit.signUpUsernameController,
                      emailController: cubit.signUpEmailController,
                    ),
                    SignUpPasswordFields(
                      passwordController: cubit.signUpPasswordController,
                      confirmPasswordController:
                          cubit.signUpConfirmPasswordController,
                      onSubmitted: () => _submit(context),
                    ),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) => CustomButton(
                        model: CustomButtonModel(
                          text: AppStrings.signUp,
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
