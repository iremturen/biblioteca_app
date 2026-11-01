import 'package:biblioteca/core/models/custom_image_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Ağ görselini yükleme ve hata durumlarıyla gösterir.
class CustomImage extends StatelessWidget {
  final CustomImageModel model;

  const CustomImage({super.key, this.model = const CustomImageModel()});

  @override
  Widget build(BuildContext context) {
    final imageUrl = model.imageUrl;

    final image = imageUrl == null || imageUrl.isEmpty
        ? _buildErrorWidget()
        : Image.network(
            imageUrl,
            width: model.width,
            height: model.height,
            fit: model.fit ?? BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;

              return model.placeholder ??
                  const Center(child: CircularProgressIndicator());
            },
            errorBuilder: (context, error, stackTrace) {
              return _buildErrorWidget();
            },
          );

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
          child: const Center(child: Icon(CupertinoIcons.photo)),
        );
  }
}
