import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/models/custom_text_field_model.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final CustomTextFieldModel model;

  const CustomTextField({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final defaultDecoration = InputDecoration(
      labelText: model.label,
      hintText: model.hint,
      errorText: model.errorText,
      helperText: model.helperText,
      prefixIcon: model.prefixIcon,
      suffixIcon: model.suffixIcon,
      filled: model.fillColor != null,
      fillColor: model.fillColor,
      border: OutlineInputBorder(
        borderRadius:
            model.borderRadius ??
            BorderRadius.circular(AppBorderRadius.large.value),
      ),
    );

    return TextFormField(
      controller: model.controller,
      focusNode: model.focusNode,
      initialValue: model.controller == null ? model.initialValue : null,
      keyboardType: model.keyboardType,
      textInputAction: model.textInputAction,
      obscureText: model.obscureText ?? false,
      enabled: model.enabled,
      readOnly: model.readOnly ?? false,
      maxLines: model.obscureText == true ? 1 : model.maxLines,
      minLines: model.minLines,
      maxLength: model.maxLength,
      textCapitalization: model.textCapitalization,
      inputFormatters: model.inputFormatters,
      validator: model.validator,
      onChanged: model.onChanged,
      onFieldSubmitted: model.onSubmitted,
      onTap: model.onTap,
      style: model.textStyle,
      textAlign: model.textAlign,
      textAlignVertical: model.textAlignVertical,
      decoration: model.decoration ?? defaultDecoration,
    );
  }
}
