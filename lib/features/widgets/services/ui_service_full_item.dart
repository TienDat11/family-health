import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';

class UIServiceFullItem extends StatelessWidget {
  final ServiceListEntity entity;
  final OnServiceItemClick? onClicked;
  final OnDeleteFavoriteItemClick? onDeleteFavorite;
  final OnAddFavoriteItemClick? onAddFavorite;

  const UIServiceFullItem({
    super.key,
    required this.entity,
    this.onClicked,
    this.onAddFavorite,
    this.onDeleteFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onClicked?.call(entity.id);
      },
      child: Container(
        padding: EdgeInsets.all(UISizes.square.r4),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              UIColors.splashGradientTop,
              UIColors.splashGradientBottom,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(UISizes.square.r16),
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          children: [
            Stack(
              children: [
                BorderImage.network(
                  url:
                      "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
                  heightImage: UISizes.height.h100,
                  widthImage: double.infinity,
                  borderRadius: UISizes.square.r12,
                ),
                Positioned(
                  top: UISizes.square.r4,
                  right: UISizes.square.r4,
                  child: GestureDetector(
                    onTap: onDeleteFavorite,
                    child: Container(
                      decoration: BoxDecoration(
                        color: UIColors.white.withOpacity(0.56),
                        shape: BoxShape.circle,
                      ),
                      height: UISizes.square.r32,
                      width: UISizes.square.r32,
                      padding: EdgeInsets.all(UISizes.square.r6),
                      child: SvgPicture.asset(UISvgs.activeHeartSvg),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.square.r8,
                vertical: UISizes.square.r4,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(
                                title: "GÓI VIP",
                                titleColor: UIColors.white,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: UISizes.height.h4),
                              Row(
                                children: [
                                  Expanded(
                                    child: UIText(
                                      title: context.used(200),
                                      titleColor: UIColors.white,
                                      titleSize: UISizes.font.sp10,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  SvgPicture.asset(
                                    UISvgs.starSvg,
                                    height: UISizes.square.r11,
                                    width: UISizes.square.r11,
                                  ),
                                  UIText(
                                    title: "4,8",
                                    titleColor: UIColors.white,
                                    titleSize: UISizes.font.sp10,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                        SizedBox(width: UISizes.width.w20),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              UIText(
                                title: context.onlyFrom,
                                titleColor: UIColors.white,
                                titleSize: UISizes.font.sp10,
                                fontWeight: FontWeight.w300,
                                fontStyle: FontStyle.italic,
                              ),
                              UIText(
                                title: context.vnd("1000"),
                                titleColor: UIColors.white,
                                titleSize: UISizes.font.sp16,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: UISizes.square.r24,
                    height: UISizes.square.r24,
                    decoration: BoxDecoration(
                      color: UIColors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(UISizes.square.r4),
                    child: SvgPicture.asset(
                      UISvgs.arrowRightSvg,
                      colorFilter: ColorFilter.mode(
                        UIColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
