part of '../settings_presentation_imports.dart';

/// Ayarlar kartındaki tek bir eylem satırının verisini taşır.
class SettingsActionItemModel {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Color? iconColor;
  final bool showChevron;

  const SettingsActionItemModel({
    required this.icon,
    required this.title,
    this.onTap,
    this.iconColor,
    this.showChevron = true,
  });
}

/// Ayarlar eylem kartının başlık ve satır verilerini taşır.
class SettingsActionCardModel {
  final String? title;
  final List<SettingsActionItemModel> items;
  final Color? backgroundColor;

  const SettingsActionCardModel({
    required this.items,
    this.title,
    this.backgroundColor,
  });
}
