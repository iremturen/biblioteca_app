import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/utils/form_validators.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/forgot_password_cubit.dart';
import '../widgets/auth_widgets.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({
    super.key,
    required this.onResetLinkSent,
    required this.onBackToSignIn,
  });

  final VoidCallback onResetLinkSent;
  final VoidCallback onBackToSignIn;

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<ForgotPasswordCubit>().submit(_emailController.text.trim());
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: CustomText(model: CustomTextModel(text: message)),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        switch (state.status) {
          case ForgotPasswordStatus.success:
            _showMessage(AppStrings.resetLinkSent);
            widget.onResetLinkSent();
          case ForgotPasswordStatus.failure:
            _showMessage(state.errorMessage ?? '');
          case ForgotPasswordStatus.initial:
          case ForgotPasswordStatus.loading:
            break;
        }
      },
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(showBackButton: true),
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.large.value),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - AppSpacing.large.value * 2,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppSizes.authFormMaxWidth,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        spacing: AppSpacing.large.value,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const AuthHeader(
                            title: AppStrings.forgotPasswordTitle,
                            subtitle: AppStrings.forgotPasswordSubtitle,
                          ),
                          CustomTextField(
                            model: CustomTextFieldModel(
                              controller: _emailController,
                              label: AppStrings.email,
                              hint: AppStrings.emailHint,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _submit(),
                              fillColor: AppColors.white,
                              prefixIcon: const CustomIcon(
                                model: CustomIconModel(
                                  icon: CupertinoIcons.mail,
                                ),
                              ),
                              validator: FormValidators.validateEmail,
                            ),
                          ),
                          BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                            builder: (context, state) => CustomButton(
                              model: CustomButtonModel(
                                text: AppStrings.sendResetLink,
                                onPressed: _submit,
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
                            onPressed: widget.onBackToSignIn,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
