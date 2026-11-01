import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CustomScaffold extends StatelessWidget {
  const CustomScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.extendBody = false,
    this.backgroundColor = AppColors.background,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final bool extendBody;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: backgroundColor,
    extendBody: extendBody,
    appBar: appBar,
    body: body,
  );
}
