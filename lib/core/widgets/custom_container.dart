import 'package:biblioteca_app/core/models/custom_container_model.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final CustomContainerModel model;

  const CustomContainer({
    super.key,
    this.model = const CustomContainerModel(),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: model.width,
      height: model.height,
      padding: model.padding,
      margin: model.margin,
      alignment: model.alignment,
      constraints: model.constraints,
      clipBehavior: model.clipBehavior,
      color: model.decoration == null ? model.color : null,
      decoration: model.decoration,
      child: model.child,
    );
  }
}