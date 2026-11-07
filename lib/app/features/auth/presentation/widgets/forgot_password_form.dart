part of '../auth_presentation_imports.dart';

class ForgotPasswordForm extends StatelessWidget {
  const ForgotPasswordForm({super.key});

  void _submit(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    FocusScope.of(context).unfocus();
    cubit.submitPasswordResetForm();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    return Form(
      key: cubit.forgotPasswordFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.large.value,
        children: [
          CustomTextField(
            model: CustomTextFieldModel(
              controller: cubit.forgotPasswordEmailController,
              label: AppStrings.email,
              hint: AppStrings.emailHint,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(context),
              fillColor: AppColors.white,
              prefixIcon: const CustomIcon(
                model: CustomIconModel(icon: CupertinoIcons.mail),
              ),
              validator: FormValidators.validateEmail,
            ),
          ),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) => CustomButton(
              model: CustomButtonModel(
                text: AppStrings.sendResetLink,
                onPressed: () => _submit(context),
                backgroundColor: AppColors.terracotta,
                foregroundColor: AppColors.white,
                height: AppSizes.buttonHeight,
                isExpanded: true,
                isLoading: state.isLoading,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
