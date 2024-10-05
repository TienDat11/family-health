import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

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

    return BlocSelector<HomeBloc, HomeState, List<BannerEntity>>(
      selector: (state) => state.banners,
      builder: (_, banners) {
        int numOfBanners = 15;
        return Column(
          children: [
            CarouselSlider.builder(
              options: carouselOptions,
              itemCount: numOfBanners,
              itemBuilder: (_, int itemIndex, int pageViewIndex) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                  child: Container(
                    decoration: BoxDecoration(
                        color: UIColors.primary,
                        borderRadius: BorderRadius.circular(8.0),
                        boxShadow: [
                          BoxShadow(
                            color: UIColors.black.withOpacity(0.04),
                            blurRadius: UISizes.square.r12,
                            offset: const Offset(0, -4),
                          ),
                        ]),
                  ),
                );
              },
            ),
            DotsIndicator(
              dotsCount: numOfBanners,
              position: _initialPage.toDouble(),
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
      },
    );
  }
}
