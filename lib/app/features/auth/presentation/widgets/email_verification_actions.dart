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
import '../cubit/auth_cubit.dart';

class EmailVerificationActions extends StatelessWidget {
  const EmailVerificationActions({
    super.key,
    required this.onBackToSignIn,
  });

  final VoidCallback onBackToSignIn;

  Future<void> _backToSignIn(BuildContext context) async {
    await context.read<AuthCubit>().signOut();
    if (!context.mounted) return;
    onBackToSignIn();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final cubit = context.read<AuthCubit>();

        return Column(
          spacing: AppSpacing.medium.value,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomButton(
              model: CustomButtonModel(
                text: AppStrings.checkVerification,
                onPressed: cubit.checkEmailVerified,
                backgroundColor: AppColors.terracotta,
                foregroundColor: AppColors.white,
                height: AppSizes.buttonHeight,
                isExpanded: true,
                isLoading: state.isLoading,
              ),
            ),
            CustomButton(
              model: CustomButtonModel(
                text: AppStrings.sendVerificationEmail,
                onPressed: state.isLoading
                    ? null
                    : cubit.sendVerificationEmail,
                backgroundColor: AppColors.background,
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                height: AppSizes.buttonHeight,
                isExpanded: true,
              ),
            ),
            CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.backToSignIn,
                onPressed: () => _backToSignIn(context),
                fontSize: AppFontSize.small.value,
                fontWeight: AppFontWeight.bold.value,
              ),
            ),
          ],
        );
      },
    );
  }
}
