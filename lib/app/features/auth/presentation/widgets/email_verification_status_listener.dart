import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/app_snack_bar.dart';
import '../cubit/auth_cubit.dart';
import 'auth_status_listener.dart';

class EmailVerificationStatusListener extends StatelessWidget {
  const EmailVerificationStatusListener({
    super.key,
    required this.child,
    required this.onVerified,
  });

  final Widget child;
  final VoidCallback onVerified;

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
      child: child,
    );
  }
}
