import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class BorderImage extends StatelessWidget {
  final double borderRadius;
  final double widthImage;
  final double heightImage;
  final String? url;

  const BorderImage.network({
    super.key,
    required this.url,
    this.borderRadius = 0,
    this.heightImage = 0,
    this.widthImage = 0,
  });

  @override
  Widget build(BuildContext context) {
    if (url.isNullOrEmpty) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        clipBehavior: Clip.hardEdge,
        width: widthImage,
        height: heightImage,
        child: Image.asset(
          UIImages.defaultImage,
          fit: BoxFit.cover,
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      clipBehavior: Clip.hardEdge,
      child: CachedNetworkImage(
        imageUrl: url!,
        height: heightImage,
        width: widthImage,
        fit: BoxFit.cover,
        errorWidget: (_, __, ___) {
          return Image.asset(
            UIImages.defaultImage,
            fit: BoxFit.cover,
            width: widthImage,
            height: heightImage,
          );
        },
      ),
    );
  }
}
