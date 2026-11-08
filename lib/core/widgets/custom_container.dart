import 'package:biblioteca/core/models/custom_container_model.dart';
import 'package:flutter/material.dart';

/// Ortak boyut, boşluk ve dekorasyon ayarlarıyla kutu oluşturur.
class CustomContainer extends StatelessWidget {
  final CustomContainerModel model;

  const CustomContainer({super.key, this.model = const CustomContainerModel()});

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
      foregroundDecoration: model.foregroundDecoration,
      child: model.child,
    );
  }
}
