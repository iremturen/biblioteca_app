import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_loading_size.dart';
import '../../../core/models/custom_container_model.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/models/custom_loading_model.dart';
import '../../../core/widgets/custom_container.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../../core/widgets/custom_loading.dart';
import '../constants/app_colors.dart';

/// Kitap kapağını placeholder ve dokunma desteğiyle gösterir.
class BookCover extends StatelessWidget {
  final String? imageUrl;
  final double borderRadius;
  final double? width;
  final double? height;
  final IconData icon;
  final double? iconSize;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? placeholderBorderColor;
  final List<BoxShadow>? boxShadow;
  final bool showLoadingIndicator;
  final double? loadingSize;
  final VoidCallback? onTap;

  const BookCover({
    super.key,
    required this.imageUrl,
    required this.borderRadius,
    this.width,
    this.height,
    this.icon = Icons.menu_book_rounded,
    this.iconSize,
    this.iconColor,
    this.backgroundColor,
    this.placeholderBorderColor,
    this.boxShadow,
    this.showLoadingIndicator = false,
    this.loadingSize,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cover = imageUrl == null
        ? _placeholder(theme)
        : CachedNetworkImage(
            imageUrl: imageUrl!,
            fit: BoxFit.cover,
            placeholder: (_, _) =>
                showLoadingIndicator ? _loading() : _placeholder(theme),
            errorWidget: (_, _, _) => _placeholder(theme),
          );

    return CustomContainer(
      model: CustomContainerModel(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: backgroundColor ?? theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: boxShadow,
        ),
        child: onTap == null ? cover : InkWell(onTap: onTap, child: cover),
      ),
    );
  }

  Widget _placeholder(ThemeData theme) {
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: placeholderBorderColor == null
              ? null
              : Border.all(color: placeholderBorderColor!),
        ),
        child: Center(
          child: CustomIcon(
            model: CustomIconModel(
              icon: icon,
              size: iconSize,
              color: iconColor ?? theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
//notum: bunun csutomı olması gerkti onu kullan
  Widget _loading() {
    return Center(
      child: CustomLoading(
        model: CustomLoadingModel(
          size: loadingSize ?? AppLoadingSize.small.value,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
