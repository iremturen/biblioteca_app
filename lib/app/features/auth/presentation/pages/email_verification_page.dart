import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import 'package:biblioteca/app/common/widgets/app_snack_bar.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_status_listener.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class EmailVerificationPage extends StatelessWidget {
  final String email;
  final VoidCallback onVerified;
  final VoidCallback onBackToSignIn;

  const EmailVerificationPage({
    super.key,
    required this.email,
    required this.onVerified,
    required this.onBackToSignIn,
  });

  void _showMessage(
    BuildContext context,
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    AppSnackBar.show(
      context,
      host: context.read<AuthCubit>(),
      message: message,
      type: type,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuthStatusListener(
      onStatus: {
        AuthStatus.verificationEmailSent: () => _showMessage(
          context,
          AppStrings.verificationEmailSent,
          type: AppSnackBarType.success,
        ),
        AuthStatus.notVerified: () =>
            _showMessage(context, AppStrings.emailNotVerified),
        AuthStatus.verified: onVerified,
      },
      child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          final cubit = context.read<AuthCubit>();

          return CustomScaffold(
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppSpacing.large.value),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppSizes.authFormMaxWidth,
                    ),
                    child: Column(
                      spacing: AppSpacing.large.value,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const CustomIcon(
                          model: CustomIconModel(
                            icon: CupertinoIcons.envelope_badge,
                            size: AppSizes.emailVerificationIconSize,
                            color: AppColors.primary,
                          ),
                        ),
                        CustomText(
                          model: CustomTextModel(
                            text: AppStrings.verifyEmailTitle,
                            fontSize: AppFontSize.extraLarge.value,
                            fontWeight: AppFontWeight.bold.value,
                            textAlign: TextAlign.center,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        CustomText(
                          model: CustomTextModel(
                            text:
                                '${AppStrings.verifyEmailInstructions}\n\n$email',
                            fontSize: AppFontSize.medium.value,
                            textAlign: TextAlign.center,
                            color: colorScheme.onSurface.withValues(
                              alpha: AppOpacity.muted.value,
                            ),
                          ),
                        ),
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
                        TextButton(
                          onPressed: () async {
                            await cubit.signOut();
                            onBackToSignIn();
                          },
                          child: CustomText(
                            model: CustomTextModel(
                              text: AppStrings.backToSignIn,
                              fontSize: AppFontSize.small.value,
                              fontWeight: AppFontWeight.bold.value,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
