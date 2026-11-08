import 'package:biblioteca/core/models/custom_image_model.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';
import 'package:biblioteca/core/models/custom_loading_model.dart';
import 'package:biblioteca/core/widgets/custom_loading.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:flutter/cupertino.dart';

/// Ağ görselini yükleme ve hata durumlarıyla gösterir.
class CustomImage extends StatelessWidget {
  final CustomImageModel model;

  const CustomImage({super.key, this.model = const CustomImageModel()});

  @override
  Widget build(BuildContext context) {
    final imageUrl = model.imageUrl;

    final image = <bool, Widget>{
      true: _buildErrorWidget(),
      false: Image.network(
        imageUrl ?? '',
        width: model.width,
        height: model.height,
        fit: model.fit ?? BoxFit.cover,
        loadingBuilder: (context, child, progress) => <bool, Widget>{
          true: child,
          false:
              model.placeholder ??
              Center(
                child: CustomLoading(
                  model: CustomLoadingModel(size: AppLoadingSize.small.value),
                ),
              ),
        }[progress == null]!,
        errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
      ),
    }[imageUrl == null || imageUrl.isEmpty]!;

    return ClipRRect(
      borderRadius: model.borderRadius ?? BorderRadius.zero,
      child: Container(
        width: model.width,
        height: model.height,
        color: model.backgroundColor,
        child: image,
      ),
    );
  }

  Widget _buildErrorWidget() {
    return model.errorWidget ??
        SizedBox(
          width: model.width,
          height: model.height,
          child: const Center(
            child: CustomIcon(
              model: CustomIconModel(icon: CupertinoIcons.photo),
            ),
          ),
        );
  }
}
