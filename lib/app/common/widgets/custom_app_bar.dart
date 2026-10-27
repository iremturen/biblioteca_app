import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final CustomAppBarModel model;

  const CustomAppBar({super.key, this.model = const CustomAppBarModel()});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Widget? leading = model.leading;
    if (leading == null && model.showBackButton) {
      leading = CustomIcon(
        model: CustomIconModel(
          icon: Icons.arrow_back_ios_new_rounded,
          color: colorScheme.onSurface,
          onPressed: model.onBack ?? () => Navigator.of(context).maybePop(),
        ),
      );
    }

    final title =
        model.titleWidget ??
        (model.title == null
            ? null
            : CustomText(
                model: CustomTextModel(
                  text: model.title!,
                  style: model.titleStyle,
                  color: model.titleColor ?? colorScheme.onSurface,
                ),
              ));

    return AppBar(
      backgroundColor: model.backgroundColor,
      centerTitle: model.centerTitle,
      automaticallyImplyLeading: false,
      leading: leading,
      title: title,
      actions: model.actions,
    );
  }
}
