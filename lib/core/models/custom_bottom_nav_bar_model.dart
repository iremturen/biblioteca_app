import 'package:flutter/material.dart';

/// Alt gezinme çubuğundaki tek bir sekmenin verisini taşır.
class CustomBottomNavItemModel {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isHighlighted;

  const CustomBottomNavItemModel({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.isHighlighted = false,
  });
}

/// Alt gezinme çubuğunun sekme ve seçim ayarlarını taşır.
class CustomBottomNavBarModel {
  final List<CustomBottomNavItemModel> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color? backgroundColor;
  final Color? activeColor;
  final Color? inactiveColor;

  const CustomBottomNavBarModel({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor,
    this.activeColor,
    this.inactiveColor,
  });
}
