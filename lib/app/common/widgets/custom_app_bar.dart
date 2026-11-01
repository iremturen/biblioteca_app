import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';

/// Uygulamada ortak başlık çubuğu görünümünü oluşturur.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final CustomAppBarModel model;

  const CustomAppBar({super.key, this.model = const CustomAppBarModel()});

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (model.showDivider ? AppBorderWidth.thin.value : 0),
  );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Widget? leading = model.leading;
    if (leading == null && model.showBackButton) {
      leading = CustomIcon(
        model: CustomIconModel(
          icon: CupertinoIcons.chevron_back,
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
                  fontSize: model.titleFontSize ?? AppFontSize.large.value,
                  fontWeight: AppFontWeight.bold.value,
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
      bottom: model.showDivider
          ? PreferredSize(
              preferredSize: Size.fromHeight(AppBorderWidth.thin.value),
              child: Divider(
                height: AppBorderWidth.thin.value,
                thickness: AppBorderWidth.thin.value,
                color: AppColors.borderGray,
              ),
            )
          : null,
    );
  }
}
