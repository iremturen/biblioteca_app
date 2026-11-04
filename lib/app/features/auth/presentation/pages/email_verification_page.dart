import 'package:flutter/cupertino.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/widgets/custom_header.dart';
import '../widgets/email_verification_actions.dart';
import '../widgets/email_verification_status_listener.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';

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

  @override
  Widget build(BuildContext context) {
    return EmailVerificationStatusListener(
      onVerified: onVerified,
      child: CustomScaffold(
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
                    CustomHeader(
                      title: AppStrings.verifyEmailTitle,
                      subtitle: '${AppStrings.verifyEmailInstructions}\n\n$email',
                      alignment: TextAlign.center,
                    ),
                    EmailVerificationActions(
                      onBackToSignIn: onBackToSignIn,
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
