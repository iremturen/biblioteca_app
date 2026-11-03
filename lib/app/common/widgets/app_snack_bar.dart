import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../constants/app_colors.dart';
import '../models/app_snack_bar_notice.dart';

export '../models/app_snack_bar_notice.dart' show AppSnackBarType;

/// Ekranın ortasında kısa süre görünen uygulama bildirimini gösterir.
abstract final class AppSnackBar {
  AppSnackBar._();

  static const _fadeDuration = Duration(milliseconds: 180);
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
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _CenteredAppSnackBar(
        stream: host.snackBarStream,
        initialNotice: host.currentSnackBar,
        fadeDuration: _fadeDuration,
        onDismiss: () {
          if (!identical(_entry, entry)) return;
          entry.remove();
          _entry = null;
          _host = null;
        },
      ),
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

class _CenteredAppSnackBar extends StatefulWidget {
  const _CenteredAppSnackBar({
    required this.stream,
    required this.initialNotice,
    required this.fadeDuration,
    required this.onDismiss,
  });

  final Stream<AppSnackBarNotice?> stream;
  final AppSnackBarNotice? initialNotice;
  final Duration fadeDuration;
  final VoidCallback onDismiss;

  @override
  State<_CenteredAppSnackBar> createState() => _CenteredAppSnackBarState();
}

class _CenteredAppSnackBarState extends State<_CenteredAppSnackBar> {
  AppSnackBarNotice? _notice;
  AppSnackBarNotice? _displayNotice;
  bool _visible = false;
  bool _dismissScheduled = false;

  @override
  void initState() {
    super.initState();
    _notice = widget.initialNotice;
    _displayNotice = _notice;
    _visible = _notice != null;
  }

  void _onNoticeChanged(AppSnackBarNotice? notice) {
    if (!mounted) return;
    if (notice != null) {
      _dismissScheduled = false;
      setState(() {
        _notice = notice;
        _displayNotice = notice;
        _visible = true;
      });
      return;
    }

    _notice = null;
    _dismissScheduled = true;
    setState(() => _visible = false);
    Future<void>.delayed(widget.fadeDuration, () {
      if (mounted && _dismissScheduled) widget.onDismiss();
    });
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<AppSnackBarNotice?>(
    stream: widget.stream,
    initialData: _notice,
    builder: (context, snapshot) {
      final notice = snapshot.data;
      if (notice != _notice) {
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _onNoticeChanged(notice),
        );
      }
      final currentNotice = notice ?? _displayNotice;
      if (currentNotice == null) return const SizedBox.shrink();

      final (color, icon) = switch (currentNotice.type) {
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
                child: AnimatedOpacity(
                  opacity: _visible ? 1 : 0,
                  duration: widget.fadeDuration,
                  child: AnimatedScale(
                    scale: _visible ? 1 : 0.96,
                    duration: widget.fadeDuration,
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
                                  currentNotice.message,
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
      );
    },
  );
}
