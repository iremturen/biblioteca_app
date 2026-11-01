import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_border_width.dart';
import '../../../core/constants/app_font_family.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_text_field_model.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

/// Arama metni girişi ve arama etkileşimlerini sağlar.
class CustomSearchBar extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final String hintText;
  final double? verticalPadding;

  const CustomSearchBar({
    super.key,
    required this.onChanged,
    this.hintText = AppStrings.exploreSearchHint,
    this.verticalPadding,
  });

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  final _focusNode = FocusNode();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  TextStyle get _inputStyle => TextStyle(
    fontFamily: AppFontFamily.body,
    fontSize: AppFontSize.regular.value,
    height: 1,
    leadingDistribution: TextLeadingDistribution.even,
    color: Theme.of(context).colorScheme.onSurface,
  );

  @override
  Widget build(BuildContext context) {
    final radius = AppBorderRadius.extraLarge.value;
    return ListenableBuilder(
      listenable: _focusNode,
      builder: (context, _) => AnimatedContainer(
        duration: const Duration(
          milliseconds: AppSizes.searchFocusAnimationMilliseconds,
        ),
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
                      alpha: AppOpacity.subtle.value,
                    ),
                    blurRadius: AppSpacing.small.value,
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
                blur: AppSpacing.medium.value,
                refractionIndex: AppSizes.searchGlassRefractionIndex,
                shadow: LiquidGlassShadow(
                  blur: AppSpacing.compact.value,
                  opacity: AppOpacity.subtle.value,
                  insideGlass: false,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.compact.value,
                  vertical: widget.verticalPadding ?? AppSpacing.compact.value,
                ),
                child: Row(
                  children: [
                    const CustomIcon(
                      model: CustomIconModel(
                        icon: CupertinoIcons.search,
                        color: AppColors.warmGray,
                      ),
                    ),
                    SizedBox(width: AppSpacing.small.value),
                    Expanded(
                      child: Theme(
                        data: Theme.of(
                          context,
                        ).copyWith(visualDensity: VisualDensity.standard),
                        child: DefaultTextHeightBehavior(
                          textHeightBehavior: const TextHeightBehavior(
                            applyHeightToFirstAscent: false,
                            applyHeightToLastDescent: false,
                          ),
                          child: CustomTextField(
                            model: CustomTextFieldModel(
                              controller: _controller,
                              focusNode: _focusNode,
                              keyboardType: TextInputType.text,
                              textInputAction: TextInputAction.search,
                              textAlignVertical: TextAlignVertical.center,
                              textStyle: _inputStyle,
                              onChanged: widget.onChanged,
                              decoration: InputDecoration(
                                isCollapsed: true,
                                isDense: true,
                                hintText: widget.hintText,
                                hintStyle: _inputStyle.copyWith(
                                  color: AppColors.warmGray,
                                ),
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (value.text.isNotEmpty) ...[
                      SizedBox(width: AppSpacing.extraSmall.value),
                      IconButton(
                        onPressed: () {
                          _controller.clear();
                          widget.onChanged('');
                        },
                        tooltip: AppStrings.exploreSearchClear,
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        constraints: BoxConstraints.tightFor(
                          width: AppSpacing.large.value,
                          height: AppSpacing.large.value,
                        ),
                        icon: Icon(
                          CupertinoIcons.clear_circled_solid,
                          color: AppColors.warmGray,
                          size: AppSpacing.large.value,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
