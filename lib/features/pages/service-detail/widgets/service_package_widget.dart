import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ServicePackageWidget extends StatelessWidget {
  const ServicePackageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: context.priceList,
          titleColor: UIColors.text,
          fontWeight: FontWeight.w700,
          titleSize: UISizes.font.sp16,
        ),
        SizedBox(height: UISizes.height.h12),
        const ServicePackageItem(),
        SizedBox(height: UISizes.height.h12),
        const ServicePackageItem(),
        SizedBox(height: UISizes.height.h12),
        const ServicePackageItem(),
      ],
    );
  }
}

class ServicePackageItem extends StatelessWidget {
  const ServicePackageItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
              borderRadius: BorderRadius.circular(UISizes.square.r8),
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
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title:
                            "Massage đá nóng Massage đá nóng Massage đá nóng",
                        titleColor: UIColors.text,
                        fontWeight: FontWeight.w600,
                        titleSize: UISizes.font.sp14,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                    ),
                    const PackageTag.hot(),
                  ],
                ),
                SizedBox(height: UISizes.height.h12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: UIText(
                        title: context.numOfMinutes(60),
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
                        title: context.numOfMinutes(90),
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
                        title: context.numOfMinutes(120),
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
    );
  }
}

enum TagEnum {
  hot,
  sale,
  empty,
}

class PackageTag extends StatelessWidget {
  final TagEnum tag;

  const PackageTag.hot({super.key, this.tag = TagEnum.hot});
  const PackageTag.sale({super.key, this.tag = TagEnum.sale});
  const PackageTag.empty({super.key, this.tag = TagEnum.empty});

  @override
  Widget build(BuildContext context) {
    if (tag == TagEnum.hot) {
      return Container(
        padding: EdgeInsets.symmetric(
          vertical: UISizes.square.r6,
          horizontal: UISizes.square.r8,
        ),
        decoration: BoxDecoration(
          color: UIColors.red50,
          borderRadius: BorderRadius.circular(UISizes.square.r12),
        ),
        child: Row(
          children: [
            SvgPicture.asset(UISvgs.hotSvg),
            UIText(
              title: 'HOT',
              titleColor: UIColors.red500,
              titleSize: UISizes.font.sp10,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      );
    }

    if (tag == TagEnum.sale) {
      return Container(
        padding: EdgeInsets.symmetric(
          vertical: UISizes.square.r6,
          horizontal: UISizes.square.r8,
        ),
        decoration: BoxDecoration(
          color: UIColors.orange50,
          borderRadius: BorderRadius.circular(UISizes.square.r12),
        ),
        child: Row(
          children: [
            SvgPicture.asset(UISvgs.hotSvg),
            UIText(
              title: 'Best seller',
              titleColor: UIColors.orange500,
              titleSize: UISizes.font.sp10,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
