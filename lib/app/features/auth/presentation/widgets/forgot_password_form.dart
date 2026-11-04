import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/utils/form_validators.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/auth_cubit.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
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
    context.read<AuthCubit>().sendPasswordResetEmail(
      _emailController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.large.value,
        children: [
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
                model: CustomIconModel(icon: CupertinoIcons.mail),
              ),
              validator: FormValidators.validateEmail,
            ),
          ),
          BlocBuilder<AuthCubit, AuthState>(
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
        ],
      ),
    );
  }
}
