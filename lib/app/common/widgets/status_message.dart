import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_strings.dart';

/// Displays a centered status message with an optional retry or custom action.
class StatusMessage extends StatelessWidget {
  const StatusMessage({
    super.key,
    required this.message,
    this.onRetry,
    this.retryLabel = AppStrings.profileRetry,
    this.action,
    this.messageColor,
  });

  final String message;
  final VoidCallback? onRetry;
  final String retryLabel;
  final Widget? action;
  final Color? messageColor;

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
                text: message,
                fontSize: AppFontSize.medium.value,
                textAlign: TextAlign.center,
                color: messageColor ?? Theme.of(context).colorScheme.onSurface,
              ),
            ),
            if (action != null)
              action!
            else if (onRetry != null) ...[
              TextButton(
                onPressed: onRetry,
                child: CustomText(
                  model: CustomTextModel(
                    text: retryLabel,
                    fontSize: AppFontSize.small.value,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
