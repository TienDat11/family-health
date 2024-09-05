import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_package_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_promotion_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_review_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_serve_time.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({super.key});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: Stack(
        children: [
          Image.asset(
            UIImages.serviceHeader,
            height: UISizes.height.h184,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            margin: EdgeInsets.only(top: UISizes.height.h160),
            decoration: BoxDecoration(
              color: UIColors.background,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(UISizes.square.r24),
                topRight: Radius.circular(UISizes.square.r24),
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(
                      left: UISizes.square.r16,
                      right: UISizes.square.r16,
                      top: UISizes.square.r16,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(
                                title: "Gói Affordable",
                                titleColor: UIColors.primaryColor,
                                fontWeight: FontWeight.w700,
                                titleSize: UISizes.font.sp20,
                              ),
                              SizedBox(height: UISizes.height.h12),
                              Row(
                                children: [
                                  UIText(
                                    title: context.used(450),
                                    titleColor: UIColors.title,
                                    fontWeight: FontWeight.w300,
                                    titleSize: UISizes.font.sp14,
                                  ),
                                  Spacer(),
                                  SvgPicture.asset(
                                    UISvgs.starSvg,
                                    height: UISizes.square.r12,
                                    width: UISizes.square.r12,
                                  ),
                                  UIText(
                                    title: "4,8 (320)",
                                    fontWeight: FontWeight.w400,
                                    titleSize: UISizes.font.sp14,
                                    titleColor: UIColors.text,
                                  ),
                                ],
                              ),
                              SizedBox(height: UISizes.height.h12),
                              UIText(
                                title:
                                    "Pen union device select content group fill layer object. Asset bullet reesizing clip overflow. Editor object flatten pencil invite. Auto horizontal pen create community. ",
                                titleColor: UIColors.text,
                                fontWeight: FontWeight.w300,
                                titleSize: UISizes.font.sp14,
                              ),
                            ],
                          ),
                          SizedBox(height: UISizes.height.h24),
                          const ServiceServeTime(),
                          SizedBox(height: UISizes.height.h24),
                          const ServicePackageWidget(),
                          SizedBox(height: UISizes.height.h24),
                          const ServicePromotionWidget(),
                          SizedBox(height: UISizes.height.h24),
                          const ServiceReviewWidget(),
                          SizedBox(height: UISizes.height.h24),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  height: UISizes.height.h58 +
                      MediaQuery.of(context).padding.bottom,
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).padding.bottom),
                  decoration: BoxDecoration(
                    color: UIColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: UIColors.black.withOpacity(0.04),
                        blurRadius: UISizes.square.r12,
                        offset: const Offset(0, -4),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: context.selected,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp12,
                            ),
                            SizedBox(height: UISizes.height.h4),
                            UIText(
                              title: context.numOfSelectedServices("02"),
                              titleColor: UIColors.primaryColor,
                              fontWeight: FontWeight.w500,
                              titleSize: UISizes.font.sp14,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: UISizes.square.r24,
                        height: UISizes.square.r24,
                        child: SvgPicture.asset(UISvgs.cartSvg),
                      ),
                      UIFullFillButton(
                        onPressed: () {},
                        backgroundColor: UIColors.primary,
                        child: Row(
                          children: [
                            UIText(
                              title: "Đặt ngay",
                              titleColor: UIColors.white,
                              fontWeight: FontWeight.w500,
                              titleSize: UISizes.font.sp13,
                            ),
                            SizedBox(width: UISizes.width.w4),
                            SizedBox(
                              width: UISizes.square.r20,
                              height: UISizes.square.r20,
                              child: SvgPicture.asset(UISvgs.directionRightSvg),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
