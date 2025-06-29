import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class BannerSlider extends StatefulWidget {
  final List<BannerEntity> entities;
  final bool isInitialLoading;
  const BannerSlider({
    super.key,
    required this.entities,
    required this.isInitialLoading,
  });

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  int _initialPage = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isInitialLoading) {
      return Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            child: LoadingSkeleton(
              height: UISizes.height.h140,
              width: double.maxFinite,
              borderRadius: 8.0,
            ),
          ),
          SizedBox(height: UISizes.height.h8),
          LoadingSkeleton(
            height: UISizes.height.h6,
            width: UISizes.width.w100,
            borderRadius: 8.0,
          )
        ],
      );
    }

    if (widget.entities.isEmpty) {
      return const SizedBox.shrink();
    }

    final carouselOptions = CarouselOptions(
      height: UISizes.height.h140,
      aspectRatio: 16 / 9,
      viewportFraction: 1.0,
      initialPage: _initialPage,
      enableInfiniteScroll: true,
      reverse: false,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 3),
      autoPlayAnimationDuration: const Duration(milliseconds: 800),
      autoPlayCurve: Curves.fastOutSlowIn,
      enlargeCenterPage: true,
      enlargeFactor: 0.3,
      scrollDirection: Axis.horizontal,
      onPageChanged: (nextItemIndex, _) {
        _initialPage = nextItemIndex;
        setState(() {});
      },
    );

    return Column(
      children: [
        CarouselSlider.builder(
          options: carouselOptions,
          itemCount: widget.entities.length,
          itemBuilder: (_, int itemIndex, int pageViewIndex) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: Container(
                decoration: BoxDecoration(
                  color: UIColors.gray50,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: UIColors.black.withOpacity(0.04),
                      blurRadius: UISizes.square.r12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                clipBehavior: Clip.hardEdge,
                child: CachedNetworkImage(
                  imageUrl: widget.entities.elementAt(itemIndex).thumbnail,
                  height: double.maxFinite,
                  width: double.maxFinite,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) {
                    return Image.asset(
                      UIImages.defaultImage,
                      fit: BoxFit.cover,
                      height: double.maxFinite,
                      width: double.maxFinite,
                    );
                  },
                ),
              ),
            );
          },
        ),
        DotsIndicator(
          dotsCount: widget.entities.length,
          position: _initialPage.toInt(),
          decorator: DotsDecorator(
            spacing: EdgeInsets.symmetric(
              horizontal: UISizes.square.r4,
              vertical: UISizes.height.h8,
            ),
            size: Size.square(UISizes.square.r6),
            activeSize: Size(UISizes.square.r16, UISizes.square.r6),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(UISizes.square.r6),
            ),
            activeColor: UIColors.primaryColor,
            color: UIColors.lightPrimaryColor,
          ),
        )
      ],
    );
  }
}
