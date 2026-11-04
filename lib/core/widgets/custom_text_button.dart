import 'package:biblioteca/core/models/custom_text_button_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

/// Varsayılan olarak altı çizili metin düğmesi oluşturur.
class CustomTextButton extends StatelessWidget {
  final CustomTextButtonModel model;

  const CustomTextButton({
    super.key,
    this.model = const CustomTextButtonModel(),
  });

  @override
  Widget build(BuildContext context) {
    final color = model.color ?? Theme.of(context).colorScheme.primary;
    final style = TextButton.styleFrom(
      foregroundColor: color,
      padding: model.padding ?? (model.isCompact ? EdgeInsets.zero : null),
      minimumSize: model.isCompact ? Size.zero : null,
      tapTargetSize: model.isCompact ? MaterialTapTargetSize.shrinkWrap : null,
      visualDensity: model.isCompact ? VisualDensity.compact : null,
    );
    final label = CustomText(
      model: CustomTextModel(
        text: model.text,
        color: color,
        fontSize: model.fontSize,
        fontWeight: model.fontWeight,
        style: model.underline
            ? TextStyle(
                decoration: TextDecoration.underline,
                decorationColor: color,
              )
            : null,
      ),
    );

    if (model.icon != null) {
      return TextButton.icon(
        onPressed: model.onPressed,
        style: style,
        icon: Icon(model.icon),
        label: label,
      );
    }
    return TextButton(onPressed: model.onPressed, style: style, child: label);
  }
}
