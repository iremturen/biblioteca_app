import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_spacing.dart';
import '../constants/app_colors.dart';
import '../cubit/app_snack_bar_cubit.dart';

enum AppSnackBarType { info, success, error }

/// Ekranın ortasında kısa süre görünen uygulama bildirimini gösterir.
abstract final class AppSnackBar {
  AppSnackBar._();

  static const _duration = Duration(seconds: 2);
  static const _fadeDuration = Duration(milliseconds: 180);
  static OverlayEntry? _entry;

  static void show(
    BuildContext context, {
    required String message,
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    dismiss();

    final overlay = Overlay.of(context, rootOverlay: true);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _CenteredAppSnackBar(
        message: message,
        type: type,
        duration: _duration,
        fadeDuration: _fadeDuration,
        onDismiss: () {
          if (!identical(_entry, entry)) return;
          entry.remove();
          _entry = null;
        },
      ),
    );
    _entry = entry;
    overlay.insert(entry);
  }

  static void dismiss() {
    _entry?.remove();
    _entry = null;
  }
}

class _CenteredAppSnackBar extends StatelessWidget {
  const _CenteredAppSnackBar({
    required this.message,
    required this.type,
    required this.duration,
    required this.fadeDuration,
    required this.onDismiss,
  });

  final String message;
  final AppSnackBarType type;
  final Duration duration;
  final Duration fadeDuration;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (type) {
      AppSnackBarType.info => (AppColors.charcoal, Icons.info_outline),
      AppSnackBarType.success => (
        AppColors.primary,
        Icons.check_circle_outline,
      ),
      AppSnackBarType.error => (AppColors.terracotta, Icons.error_outline),
    };

    return BlocProvider(
      create: (_) => AppSnackBarCubit(
        duration: duration,
        fadeDuration: fadeDuration,
        onDismiss: onDismiss,
      )..startTimer(),
      child: BlocBuilder<AppSnackBarCubit, bool>(
        builder: (context, visible) => Positioned.fill(
          child: IgnorePointer(
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.large.value,
                  ),
                  child: AnimatedOpacity(
                    opacity: visible ? 1 : 0,
                    duration: fadeDuration,
                    child: AnimatedScale(
                      scale: visible ? 1 : 0.96,
                      duration: fadeDuration,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 380),
                        child: Material(
                          color: color,
                          elevation: 8,
                          borderRadius: BorderRadius.circular(20),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.large.value,
                              vertical: AppSpacing.medium.value,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(icon, color: AppColors.white),
                                SizedBox(width: AppSpacing.medium.value),
                                Flexible(
                                  child: Text(
                                    message,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: 14,
                                      height: 1.35,
                                    ),
                                  ),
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
          ),
        ),
      ),
    );
  }
}
