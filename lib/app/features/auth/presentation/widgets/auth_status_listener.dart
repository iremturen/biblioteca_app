import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_snack_bar.dart';
import '../cubit/auth_cubit.dart';

/// Hata mesajlarını gösterir ve verilen status'lara karşılık gelen aksiyonları çalıştırır.
class AuthStatusListener extends StatelessWidget {
  const AuthStatusListener({
    super.key,
    required this.child,
    this.onStatus = const {},
  });

  final Widget child;
  final Map<AuthStatus, VoidCallback> onStatus;

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<AuthCubit, AuthState>(
        listenWhen: (previous, current) =>
            current.errorMessage != null &&
            previous.errorMessage != current.errorMessage,
        listener: (context, state) => AppSnackBar.show(
          context,
          host: context.read<AuthCubit>(),
          message: state.errorMessage!,
          type: AppSnackBarType.error,
        ),
      ),
      BlocListener<AuthCubit, AuthState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            onStatus.containsKey(current.status),
        listener: (context, state) => onStatus[state.status]!(),
      ),
    ],
    child: child,
  );
}
