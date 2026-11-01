import 'package:flutter/material.dart';

import '../../../core/utils/device_size.dart';
import '../constants/app_colors.dart';

/// Sayfalar için uygulama genelindeki Scaffold düzenini sağlar.
class CustomScaffold extends StatelessWidget {
  const CustomScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.extendBody = false,
    this.constrainBody = false,
    this.backgroundColor = AppColors.background,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final bool extendBody;
  final bool constrainBody;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final content = constrainBody
        ? Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: DeviceSize.contentWidth(context),
              height: double.infinity,
              child: body,
            ),
          )
        : body;

    return Scaffold(
      backgroundColor: backgroundColor,
      extendBody: extendBody,
      appBar: appBar,
      body: content,
    );
  }
}
