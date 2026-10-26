import 'package:biblioteca_app/core/constants/app_border_width.dart';
import 'package:biblioteca_app/core/models/custom_loading_model.dart';
import 'package:flutter/material.dart';

class CustomLoading extends StatelessWidget {
  final CustomLoadingModel model;

  const CustomLoading({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final indicator = CircularProgressIndicator(
      strokeWidth: model.strokeWidth ?? AppBorderWidth.thick.value,
      color: model.color,
      backgroundColor: model.backgroundColor,
      semanticsLabel: model.semanticsLabel,
    );

    return SizedBox(width: model.size, height: model.size, child: indicator);
  }
}
