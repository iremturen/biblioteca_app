import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../constants/app_colors.dart';
import '../models/app_snack_bar_notice.dart';

export '../models/app_snack_bar_notice.dart' show AppSnackBarType;

/// Ekranın ortasında kısa süre görünen uygulama bildirimini gösterir.
abstract final class AppSnackBar {
  AppSnackBar._();

  static OverlayEntry? _entry;
  static AppSnackBarHost? _host;

  static void show(
    BuildContext context, {
    required AppSnackBarHost host,
    required String message,
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    dismiss();

    final overlay = Overlay.of(context, rootOverlay: true);
    final entry = OverlayEntry(
      builder: (_) => _CenteredAppSnackBar(host: host),
    );
    _entry = entry;
    _host = host;
    overlay.insert(entry);
    host.showSnackBar(message, type: type);
  }

  static void dismiss() {
    _host?.dismissSnackBar();
    _entry?.remove();
    _entry = null;
    _host = null;
  }
}

class _CenteredAppSnackBar extends StatelessWidget {
  const _CenteredAppSnackBar({required this.host});

  static const _fadeDuration = Duration(milliseconds: 180);

  final AppSnackBarHost host;

  @override
  Widget build(BuildContext context) => StreamBuilder<AppSnackBarNotice?>(
    stream: host.snackBarStream,
    initialData: host.currentSnackBar,
    builder: (context, snapshot) {
      final notice = snapshot.data;
      if (notice == null) return const SizedBox.shrink();

      final (color, icon) = switch (notice.type) {
        AppSnackBarType.info => (AppColors.charcoal, Icons.info_outline),
        AppSnackBarType.success => (
          AppColors.primary,
          Icons.check_circle_outline,
        ),
        AppSnackBarType.error => (AppColors.terracotta, Icons.error_outline),
      };

      return Positioned.fill(
        child: IgnorePointer(
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.large.value,
                ),
                child: TweenAnimationBuilder<double>(
                  key: ValueKey(notice),
                  tween: Tween(begin: 0, end: 1),
                  duration: _fadeDuration,
                  builder: (context, value, child) => Opacity(
                    opacity: value,
                    child: Transform.scale(
                      scale: 0.96 + 0.04 * value,
                      child: child,
                    ),
                  ),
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
                                notice.message,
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
      );
    },
  );
}
