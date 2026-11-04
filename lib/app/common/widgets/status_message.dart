import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/models/custom_text_button_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_button.dart';
import '../constants/app_strings.dart';

/// Yükleniyor, boş veya hata durumları için açıklama gösterir.
class StatusMessage extends StatefulWidget {
  final String message;
  final VoidCallback? onRetry;
  final String retryLabel;
  final Widget? action;
  final Color? messageColor;

  const StatusMessage({
    super.key,
    required this.message,
    this.onRetry,
    this.retryLabel = AppStrings.profileRetry,
    this.action,
    this.messageColor,
  });

  @override
  State<StatusMessage> createState() => _StatusMessageState();
}

class _StatusMessageState extends State<StatusMessage> {
  static const _retryInterval = Duration(seconds: 8);
  Timer? _retryTimer;

  @override
  void initState() {
    super.initState();
    _scheduleNetworkRetry();
  }

  @override
  void didUpdateWidget(covariant StatusMessage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.message != widget.message ||
        oldWidget.onRetry != widget.onRetry) {
      _retryTimer?.cancel();
      _scheduleNetworkRetry();
    }
  }

  @override
  void dispose() {
    _retryTimer?.cancel();
    super.dispose();
  }

  void _scheduleNetworkRetry() {
    if (widget.message != AppStrings.authErrorNetwork ||
        widget.onRetry == null) {
      return;
    }
    _retryTimer = Timer(_retryInterval, () {
      if (!mounted) return;
      widget.onRetry?.call();
      _scheduleNetworkRetry();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.small.value,
          children: [
            CustomText(
              model: CustomTextModel(
                text: widget.message,
                fontSize: AppFontSize.medium.value,
                textAlign: TextAlign.center,
                color:
                    widget.messageColor ??
                    Theme.of(context).colorScheme.onSurface,
              ),
            ),
            if (widget.action != null)
              widget.action!
            else if (widget.onRetry != null) ...[
              CustomTextButton(
                model: CustomTextButtonModel(
                  text: widget.retryLabel,
                  onPressed: () {
                    _retryTimer?.cancel();
                    widget.onRetry?.call();
                    _scheduleNetworkRetry();
                  },
                  fontSize: AppFontSize.small.value,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
