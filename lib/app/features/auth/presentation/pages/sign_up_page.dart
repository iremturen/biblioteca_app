import 'package:flutter/material.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_header.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_status_listener.dart';
import '../widgets/sign_up_form.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({
    super.key,
    required this.onSignIn,
    required this.onSignedUp,
  });

  final VoidCallback onSignIn;
  final VoidCallback onSignedUp;

  @override
  Widget build(BuildContext context) {
    return AuthStatusListener(
      onStatus: {AuthStatus.signUpSuccess: onSignedUp},
      child: CustomScaffold(
        appBar: const CustomAppBar(
          model: CustomAppBarModel(showBackButton: true),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.large.value,
                  AppSpacing.large.value,
                  AppSpacing.large.value,
                  0,
                ),
                child: const CustomHeader(
                  title: AppStrings.signUpTitle,
                  subtitle: AppStrings.signUpSubtitle,
                  alignment: TextAlign.center,
                ),
              ),
              Expanded(child: SignUpForm(onSignIn: onSignIn)),
            ],
          ),
        ),
      ),
    );
  }
}
