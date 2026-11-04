import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import 'package:biblioteca/app/common/widgets/app_snack_bar.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_header.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_status_listener.dart';
import '../widgets/auth_footer.dart';
import '../widgets/forgot_password_form.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({
    super.key,
    required this.onResetLinkSent,
    required this.onBackToSignIn,
  });

  final VoidCallback onResetLinkSent;
  final VoidCallback onBackToSignIn;

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {
        AuthStatus.passwordResetSuccess: () {
          AppSnackBar.show(
            context,
            host: context.read<AuthCubit>(),
            message: AppStrings.resetLinkSent,
            type: AppSnackBarType.success,
          );
          onResetLinkSent();
        },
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
                    child: Column(
                      spacing: AppSpacing.large.value,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const CustomHeader(
                          title: AppStrings.forgotPasswordTitle,
                          subtitle: AppStrings.forgotPasswordSubtitle,
                          alignment: TextAlign.center,
                        ),
                        const ForgotPasswordForm(),
                        AuthFooter(
                          question: AppStrings.alreadyHaveAccount,
                          actionText: AppStrings.signIn,
                          onPressed: onBackToSignIn,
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
    );
  }
}
