import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_loading_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';

class AppDialogActions extends StatelessWidget {
  const AppDialogActions({
    super.key,
    required this.cancelLabel,
    required this.confirmLabel,
    required this.onCancel,
    required this.onConfirm,
    this.confirmEnabled = true,
    this.confirmIcon,
  });

  final String cancelLabel;
  final String confirmLabel;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;
  final bool confirmEnabled;
  final IconData? confirmIcon;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.small.value,
    children: [
      Expanded(
        child: OutlinedButton(
          onPressed: onCancel,
          style: OutlinedButton.styleFrom(
            minimumSize: Size.fromHeight(AppLoadingSize.large.value),
            foregroundColor: AppColors.charcoal,
            side: const BorderSide(color: AppColors.borderGray),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
            ),
          ),
          child: CustomText(model: CustomTextModel(text: cancelLabel)),
        ),
      ),
      Expanded(
        child: FilledButton(
          onPressed: confirmEnabled ? onConfirm : null,
          style: FilledButton.styleFrom(
            minimumSize: Size.fromHeight(AppLoadingSize.large.value),
            backgroundColor: AppColors.terracotta,
            foregroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
            ),
          ),
          child: _ConfirmLabel(label: confirmLabel, icon: confirmIcon),
        ),
      ),
    ],
  );
}

class _ConfirmLabel extends StatelessWidget {
  const _ConfirmLabel({required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final text = CustomText(model: CustomTextModel(text: label));
    if (icon == null) return text;

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.small.value,
        children: [
          CustomIcon(model: CustomIconModel(icon: icon)),
          text,
        ],
      ),
    );
  }
}
