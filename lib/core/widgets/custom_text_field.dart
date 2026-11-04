import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';
import 'package:biblioteca/core/models/custom_text_field_model.dart';
import 'package:flutter/material.dart';

/// Form alanını uygulamanın ortak giriş stili ve davranışlarıyla oluşturur.
class CustomTextField extends StatelessWidget {
  final CustomTextFieldModel model;

  const CustomTextField({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final radius =
        model.borderRadius ??
        BorderRadius.circular(AppBorderRadius.large.value);
    final borderColor = model.borderColor;
    final hasCustomBorder = borderColor != null || model.borderRadius != null;
    final outline = OutlineInputBorder(
      borderRadius: radius,
      borderSide: borderColor == null
          ? const BorderSide()
          : BorderSide(
              color: borderColor,
              width: AppBorderWidth.normal.value,
            ),
    );
    final defaultDecoration = InputDecoration(
      labelText: model.label,
      hintText: model.hint,
      errorText: model.errorText,
      helperText: model.helperText,
      prefixIcon: model.prefixIcon,
      suffixIcon: model.suffixIcon,
      filled: model.fillColor == null ? null : true,
      fillColor: model.fillColor,
      border: hasCustomBorder ? outline : null,
      enabledBorder: hasCustomBorder ? outline : null,
      disabledBorder: hasCustomBorder ? outline : null,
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
