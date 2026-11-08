import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_loading_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';

class AppDialogActions extends StatelessWidget {
  const AppDialogActions({
    super.key,
    required this.cancelLabel,
    required this.confirmContent,
    required this.onCancel,
    required this.onConfirm,
  });

  final String cancelLabel;
  final Widget confirmContent;
  final VoidCallback onCancel;
  final VoidCallback? onConfirm;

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
          onPressed: onConfirm,
          style: FilledButton.styleFrom(
            minimumSize: Size.fromHeight(AppLoadingSize.large.value),
            backgroundColor: AppColors.terracotta,
            foregroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
            ),
          ),
          child: confirmContent,
        ),
      ),
    ],
  );
}
