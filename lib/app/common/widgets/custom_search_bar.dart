part of 'common_widgets_imports.dart';

/// Arama alanının görünümünü oluşturur; sorgu ve controller feature Cubit'ine aittir.
class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, required this.model});

  final CustomSearchBarModel model;

  TextStyle _inputStyle(BuildContext context) => TextStyle(
    fontFamily: AppFontFamily.body,
    fontSize: AppFontSize.regular.value,
    height: 1,
    leadingDistribution: TextLeadingDistribution.even,
    color: Theme.of(context).colorScheme.onSurface,
  );

  @override
  Widget build(BuildContext context) {
    final radius = AppBorderRadius.extraLarge.value;
    final inputStyle = _inputStyle(context);
    return AnimatedContainer(
      width: double.infinity,
      height: AppSpacing.extraLarge.value + AppSpacing.large.value,
      duration: const Duration(
        milliseconds: AppSizes.searchFocusAnimationMilliseconds,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: model.hasFocus ? AppColors.primary : AppColors.borderGray,
          width: model.hasFocus
              ? AppBorderWidth.thick.value
              : AppBorderWidth.normal.value,
        ),
        boxShadow: model.hasFocus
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
        child: LiquidGlassLens(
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
              vertical: model.verticalPadding ?? AppSpacing.compact.value,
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
                          controller: model.controller,
                          focusNode: model.focusNode,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.search,
                          textAlignVertical: TextAlignVertical.center,
                          textStyle: inputStyle,
                          onChanged: model.onChanged,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.background,
                            isCollapsed: true,
                            isDense: true,
                            hintText:
                                model.hintText ?? AppStrings.exploreSearchHint,
                            hintStyle: inputStyle.copyWith(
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
                ...<bool, List<Widget>>{
                  false: const [],
                  true: [
                    SizedBox(width: AppSpacing.extraSmall.value),
                    IconButton(
                      onPressed: model.onClear,
                      tooltip: AppStrings.exploreSearchClear,
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                      constraints: BoxConstraints.tightFor(
                        width: AppSpacing.large.value,
                        height: AppSpacing.large.value,
                      ),
                      icon: CustomIcon(
                        model: CustomIconModel(
                          icon: CupertinoIcons.clear_circled_solid,
                          color: AppColors.warmGray,
                          size: AppSpacing.large.value,
                          padding: EdgeInsets.zero,
                          tooltip: AppStrings.exploreSearchClear,
                        ),
                      ),
                    ),
                  ],
                }[model.hasText]!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
