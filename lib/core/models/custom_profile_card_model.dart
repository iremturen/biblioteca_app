import 'package:flutter/material.dart';

class CustomProfileCardItemModel {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Color? iconColor;
  final bool showChevron;

  const CustomProfileCardItemModel({
    required this.icon,
    required this.title,
    this.onTap,
    this.iconColor,
    this.showChevron = true,
  });
}

class CustomProfileCardModel {
  final String? title;
  final List<CustomProfileCardItemModel> items;
  final Color? backgroundColor;

  const CustomProfileCardModel({
    required this.items,
    this.title,
    this.backgroundColor,
  });
}
