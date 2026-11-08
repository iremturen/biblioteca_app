import 'package:flutter/material.dart';

/// AppBar'a doğrudan aktarılacak görünüm değerlerini taşır.
class CustomAppBarModel {
  const CustomAppBarModel({
    this.title,
    this.centerTitle = false,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.bottom,
  });

  final Widget? title;
  final bool centerTitle;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final PreferredSizeWidget? bottom;
}
