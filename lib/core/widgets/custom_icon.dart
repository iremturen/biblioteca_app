import 'package:biblioteca_app/core/models/custom_icon_model.dart';
import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  final CustomIconModel model;

  const CustomIcon({
    super.key,
    this.model = const CustomIconModel(),
  });

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      model.icon ?? Icons.help_outline,
      size: model.size,
      color: model.color,
    );

    if (model.onPressed == null) {
      return Padding(
        padding: model.padding ?? EdgeInsets.zero,
        child: icon,
      );
    }

    return Padding(
      padding: model.padding ?? EdgeInsets.zero,
      child: IconButton(
        onPressed: model.onPressed,
        tooltip: model.tooltip,
        icon: icon,
      ),
    );
  }
}