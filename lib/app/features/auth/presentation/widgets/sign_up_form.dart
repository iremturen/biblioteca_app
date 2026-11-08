part of '../auth_presentation_imports.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key, required this.onSignIn});

  final VoidCallback onSignIn;

  void _submit(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    FocusScope.of(context).unfocus();
    cubit.submitSignUpForm();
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
