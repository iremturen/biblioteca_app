import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

/// Uygulama bildiriminin görünürlüğünü ve kapanma zamanını yönetir.
class AppSnackBarCubit extends Cubit<bool> {
  AppSnackBarCubit({
    required this.duration,
    required this.fadeDuration,
    required this.onDismiss,
  }) : super(true);

  final Duration duration;
  final Duration fadeDuration;
  final void Function() onDismiss;
  Timer? _hideTimer;
  Timer? _dismissTimer;

  void startTimer() {
    _hideTimer = Timer(duration, () {
      if (isClosed) return;
      emit(false);
      _dismissTimer = Timer(fadeDuration, onDismiss);
    });
  }

  @override
  Future<void> close() {
    _hideTimer?.cancel();
    _dismissTimer?.cancel();
    return super.close();
  }
}
