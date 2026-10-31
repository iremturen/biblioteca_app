import 'package:flutter/material.dart';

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
  final int? maxLength;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final InputDecoration? decoration;
  final TextStyle? textStyle;
  final TextAlignVertical? textAlignVertical;
  final Color? fillColor;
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
    this.maxLength,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.decoration,
    this.textStyle,
    this.textAlignVertical,
    this.fillColor,
    this.borderRadius,
  });
}
