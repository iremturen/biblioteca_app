import 'package:flutter/material.dart';

/// CustomContainer ölçü ve dekorasyon ayarlarını taşır.
class CustomContainerModel {
  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final BoxDecoration? decoration;
  final Decoration? foregroundDecoration;
  final AlignmentGeometry? alignment;
  final BoxConstraints? constraints;
  final Clip clipBehavior;

  const CustomContainerModel({
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.decoration,
    this.foregroundDecoration,
    this.alignment,
    this.constraints,
    this.clipBehavior = Clip.none,
  });
}
