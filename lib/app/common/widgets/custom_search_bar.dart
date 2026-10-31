import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_border_width.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_text_field_model.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({
    super.key,
    required this.onChanged,
    this.hintText = AppStrings.exploreSearchHint,
    this.verticalPadding,
  });

  final ValueChanged<String> onChanged;
  final String hintText;
  final double? verticalPadding;

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  static const _focusShadowOpacity = 0.12;
  static const _glassRefractionIndex = 1.015;
  static const _focusAnimationDuration = Duration(milliseconds: 180);
  static const _focusShadowBlurRadius = 8.0;
  static const _glassBlur = 14.0;
  static const _glassShadowBlur = 10.0;
  static const _glassShadowOpacity = 0.12;

  final _focusNode = FocusNode();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius = AppBorderRadius.extraLarge.value;
    return ListenableBuilder(
      listenable: _focusNode,
      builder: (context, _) => AnimatedContainer(
        duration: _focusAnimationDuration,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: _focusNode.hasFocus
                ? AppColors.primary
                : AppColors.borderGray,
            width: _focusNode.hasFocus
                ? AppBorderWidth.thick.value
                : AppBorderWidth.normal.value,
          ),
          boxShadow: _focusNode.hasFocus
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(
                      alpha: _focusShadowOpacity,
                    ),
                    blurRadius: _focusShadowBlurRadius,
                  ),
                ]
              : const [],
        ),
        child: Padding(
          padding: EdgeInsets.all(AppBorderWidth.normal.value),
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) => LiquidGlassLens(
              style: LiquidGlassStyle(
                shape: LiquidGlassShape.continuousRoundedRectangle(
                  cornerRadius: radius - AppBorderWidth.normal.value,
                ),
                color: AppColors.glassBackground,
                blur: _glassBlur,
                refractionIndex: _glassRefractionIndex,
                shadow: const LiquidGlassShadow(
                  blur: _glassShadowBlur,
                  opacity: _glassShadowOpacity,
                  insideGlass: false,
                ),
              ),
              child: CustomTextField(
                model: CustomTextFieldModel(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.search,
                  textAlignVertical: TextAlignVertical.center,
                  onChanged: widget.onChanged,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: const TextStyle(color: AppColors.warmGray),
                    prefixIcon: const CustomIcon(
                      model: CustomIconModel(
                        icon: CupertinoIcons.search,
                        color: AppColors.warmGray,
                      ),
                    ),
                    suffixIcon: value.text.isEmpty
                        ? null
                        : CustomIcon(
                            model: CustomIconModel(
                              icon: CupertinoIcons.clear_circled_solid,
                              color: AppColors.warmGray,
                              tooltip: AppStrings.exploreSearchClear,
                              onPressed: () {
                                _controller.clear();
                                widget.onChanged('');
                              },
                            ),
                          ),
                    filled: false,
                    contentPadding: EdgeInsets.symmetric(
                      vertical:
                          widget.verticalPadding ?? AppSpacing.medium.value,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
