import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:flutter/material.dart';

/// Metni uygulamanın ortak stil ayarlarıyla gösterir.
class CustomText extends StatelessWidget {
  final CustomTextModel model;

  const CustomText({super.key, this.model = const CustomTextModel()});

  @override
  Widget build(BuildContext context) {
    final style = (model.style ?? const TextStyle()).copyWith(
      color: model.color,
      fontSize: model.fontSize,
      fontWeight: model.fontWeight,
      height: model.height,
    );

    return Text.rich(
      TextSpan(text: model.text, children: model.spans),
      textAlign: model.textAlign,
      maxLines: model.maxLines,
      overflow: model.overflow,
      softWrap: model.softWrap,
      style: style,
    );
  }
}
