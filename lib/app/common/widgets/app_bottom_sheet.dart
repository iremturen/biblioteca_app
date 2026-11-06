import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../models/app_bottom_sheet_item.dart';
import 'custom_chip.dart';

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    super.key,
    required this.title,
    required this.items,
    required this.color,
    required this.opacity,
    this.titleStyle,
  });

  final String title;
  final List<AppBottomSheetItem> items;
  final Color color;
  final double opacity;
  final TextStyle? titleStyle;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<AppBottomSheetItem> items,
    required Color color,
    required double opacity,
    TextStyle? titleStyle,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => AppBottomSheet(
        title: title,
        items: items,
        color: color,
        opacity: opacity,
        titleStyle: titleStyle,
      ),
    );
  }

  void _select(BuildContext context, AppBottomSheetItem item) {
    Navigator.of(context).pop();
    item.onSelected?.call();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.medium.value,
            children: [
              CustomText(
                model: CustomTextModel(
                  text: title,
                  fontSize: AppFontSize.large.value,
                  fontWeight: AppFontWeight.bold.value,
                  style: titleStyle,
                ),
              ),
              Wrap(
                spacing: AppSpacing.small.value,
                runSpacing: AppSpacing.small.value,
                children: [
                  for (final item in items)
                    <bool, Widget>{
                      true: CustomChip(
                        label: item.label,
                        backgroundColor: color.withValues(alpha: opacity),
                        textColor: color,
                        borderColor: color,
                        trailingIcon: item.trailingIcon,
                        onTap: <bool, VoidCallback?>{
                          true: null,
                          false: () => _select(context, item),
                        }[item.onSelected == null],
                      ),
                      false: CustomText(
                        model: CustomTextModel(
                          text: item.label,
                          fontSize: AppFontSize.medium.value,
                          color: item.textColor,
                        ),
                      ),
                    }[item.isChip]!,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
