import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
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
      body: Column(
        children: [
          Image.asset(
            UIImages.serviceHeader,
            height: 160,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(title: "Gói Affordable"),
                  SizedBox(height: UISizes.height.h12),
                  UIText(title: "450 đã sử dụng"),
                  SizedBox(height: UISizes.height.h12),
                  UIText(
                    title:
                        "Pen union device select content group fill layer object. Asset bullet reesizing clip overflow. Editor object flatten pencil invite. Auto horizontal pen create community. ",
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h24),
              Column(
                children: [
                  UIText(title: "Giờ phục vụ:"),
                  SizedBox(height: UISizes.height.h12),
                  Row(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(UISvgs.timerSvg),
                          Column(
                            children: [
                              UIText(title: "Thứ 2 - Thứ 6"),
                              UIText(title: "09:00 - 19:00"),
                            ],
                          )
                        ],
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(UISvgs.timerSvg),
                          Column(
                            children: [
                              UIText(title: "Thứ 7, Chủ nhật"),
                              UIText(title: "08:30 - 21:00"),
                            ],
                          )
                        ],
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(height: UISizes.height.h24),
              Column(
                children: [
                  UIText(title: "Bảng giá"),
                  SizedBox(height: UISizes.height.h12),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: UISizes.square.r8,
                    ),
                    decoration: BoxDecoration(
                      color: UIColors.white,
                      borderRadius: BorderRadius.circular(UISizes.square.r8),
                      boxShadow: [
                        BoxShadow(
                          color: UIColors.black.withOpacity(0.04),
                          blurRadius: UISizes.square.r12,
                        )
                      ],
                    ),
                    height: UISizes.height.h140,
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(UISizes.square.r8),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: CachedNetworkImage(
                            imageUrl:
                                "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
                            height: 124,
                            width: 124,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: UISizes.width.w12),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              UIText(
                                title:
                                    "Massage đá nóng Massage đá nóng Massage đá nóng",
                                titleColor: UIColors.text,
                                fontWeight: FontWeight.w600,
                                titleSize: UISizes.font.sp14,
                              ),
                              SizedBox(height: UISizes.height.h12),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: UIText(
                                      title: "60 phút:",
                                      titleColor: UIColors.text,
                                      fontWeight: FontWeight.w400,
                                      titleSize: UISizes.font.sp14,
                                    ),
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: "300.000 đ",
                                    titleColor: UIColors.primaryColor,
                                    fontWeight: FontWeight.w600,
                                    titleSize: UISizes.font.sp14,
                                  ),
                                ],
                              ),
                              SizedBox(height: UISizes.height.h4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: UIText(
                                      title: "90 phút:",
                                      titleColor: UIColors.text,
                                      fontWeight: FontWeight.w400,
                                      titleSize: UISizes.font.sp14,
                                    ),
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: "450.000 đ",
                                    titleColor: UIColors.discountPrice,
                                    fontWeight: FontWeight.w300,
                                    titleSize: UISizes.font.sp10,
                                    fontStyle: FontStyle.italic,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: "400.000 đ",
                                    titleColor: UIColors.primaryColor,
                                    fontWeight: FontWeight.w600,
                                    titleSize: UISizes.font.sp14,
                                  ),
                                ],
                              ),
                              SizedBox(height: UISizes.height.h4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: UIText(
                                      title: "120 phút:",
                                      titleColor: UIColors.text,
                                      fontWeight: FontWeight.w400,
                                      titleSize: UISizes.font.sp14,
                                    ),
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: "750.000 đ",
                                    titleColor: UIColors.discountPrice,
                                    fontWeight: FontWeight.w300,
                                    titleSize: UISizes.font.sp10,
                                    fontStyle: FontStyle.italic,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: "500.000 đ",
                                    titleColor: UIColors.primaryColor,
                                    fontWeight: FontWeight.w600,
                                    titleSize: UISizes.font.sp14,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
