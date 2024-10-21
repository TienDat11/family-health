import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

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
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 0),
      ),
      clipBehavior: Clip.hardEdge,
      child: CachedNetworkImage(
        imageUrl: url!,
        height: heightImage,
        width: widthImage,
        fit: BoxFit.cover,
      ),
    );
  }
}
