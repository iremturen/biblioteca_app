import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_button_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_loading_model.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_loading.dart';
import 'package:flutter/material.dart';

/// Uygulama genelinde tekrar kullanılan düğme görünümünü oluşturur.
class CustomButton extends StatelessWidget {
  final CustomButtonModel model;

  const CustomButton({super.key, this.model = const CustomButtonModel()});

  @override
  Widget build(BuildContext context) {
    final button = SizedBox(
      width: model.width,
      height: model.height,
      child: ElevatedButton(
        onPressed: model.isLoading ? null : model.onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: model.backgroundColor,
          foregroundColor: model.foregroundColor,
          padding: model.padding,
          shape: RoundedRectangleBorder(
            borderRadius:
                model.borderRadius ??
                BorderRadius.circular(AppBorderRadius.large.value),
          ),
          side: model.side,
          textStyle: model.textStyle,
        ),
        child: model.isLoading
            ? CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  strokeWidth: AppBorderWidth.thick.value,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.small.value,
                children: [
                  if (model.icon != null)
                    CustomIcon(
                      model: CustomIconModel(
                        icon: model.icon,
                        size: model.iconSize,
                      ),
                    ),
                  Flexible(
                    child: Text(model.text, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
      ),
    );

    return model.isExpanded
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
}
