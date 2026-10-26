import 'package:biblioteca_app/core/models/custom_button_model.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final CustomButtonModel model;

  const CustomButton({
    super.key,
    this.model = const CustomButtonModel(),
  });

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
            borderRadius: model.borderRadius ?? BorderRadius.circular(12),
          ),
          side: model.side,
          textStyle: model.textStyle,
        ),
        child: model.isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (model.icon != null) ...[
                    Icon(model.icon),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      model.text,
                      overflow: TextOverflow.ellipsis,
                    ),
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