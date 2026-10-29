import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_border_width.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_text_field_model.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    super.dispose();
  }

  void _handleFocusChange() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final radius = AppBorderRadius.extraLarge.value;
    final isFocused = _focusNode.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: isFocused ? AppColors.primary : AppColors.borderGray,
          width: isFocused
              ? AppBorderWidth.thick.value
              : AppBorderWidth.normal.value,
        ),
        boxShadow: isFocused
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  blurRadius: 8,
                ),
              ]
            : const [],
      ),
      child: Padding(
        padding: EdgeInsets.all(AppBorderWidth.normal.value),
        child: ValueListenableBuilder<TextEditingValue>(
          valueListenable: widget.controller,
          builder: (context, value, _) => LiquidGlassLens(
            style: LiquidGlassStyle(
              shape: LiquidGlassShape.continuousRoundedRectangle(
                cornerRadius: radius - AppBorderWidth.normal.value,
              ),
              color: const Color(0xE6FCFBF7),
              blur: 14,
              refractionIndex: 1.015,
              shadow: const LiquidGlassShadow(
                blur: 10,
                opacity: 0.12,
                insideGlass: false,
              ),
            ),
            child: CustomTextField(
              model: CustomTextFieldModel(
                controller: widget.controller,
                focusNode: _focusNode,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.search,
                onChanged: widget.onChanged,
                decoration: InputDecoration(
                  hintText: AppStrings.exploreSearchHint,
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
                              widget.controller.clear();
                              widget.onChanged('');
                            },
                          ),
                        ),
                  filled: false,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
