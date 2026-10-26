import 'package:biblioteca_app/core/models/custom_text_model.dart';
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final CustomTextModel model;

  const CustomText({super.key, this.model = const CustomTextModel()});

  @override
  Widget build(BuildContext context) {
    return Text(
      model.text,
      textAlign: model.textAlign,
      maxLines: model.maxLines,
      overflow: model.overflow,
      style: (model.style ?? const TextStyle()).copyWith(
        color: model.color,
        fontSize: model.fontSize,
        fontWeight: model.fontWeight,
        height: model.height,
      ),
    );
  }
}
