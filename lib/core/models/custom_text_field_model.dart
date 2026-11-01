import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// CustomTextField giriş, doğrulama ve stil ayarlarını taşır.
class CustomTextFieldModel {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final String? label;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool? obscureText;
  final bool? enabled;
  final bool? readOnly;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final InputDecoration? decoration;
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;
  final Color? fillColor;
  final Color? borderColor;
  final BorderRadius? borderRadius;

  const CustomTextFieldModel({
    this.controller,
    this.focusNode,
    this.initialValue,
    this.label,
    this.hint,
    this.errorText,
    this.helperText,
    this.keyboardType,
    this.textInputAction,
    this.obscureText,
    this.enabled,
    this.readOnly,
    this.maxLines,
    this.minLines,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.decoration,
    this.textStyle,
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
  });
}
