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
  final bool? isFavorite;

  const UIServiceFullItem({
    super.key,
    required this.entity,
    this.onClicked,
    this.onAddFavorite,
    this.onDeleteFavorite,
    this.isFavorite,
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
                  url: entity.thumbnail,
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
                      child: SvgPicture.asset(
                        isFavorite == true ? UISvgs.activeHeartSvg : UISvgs.heartSvg,
                      ),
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
                                title: entity.title.toUpperCase(),
                                titleColor: UIColors.white,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: UISizes.height.h4),
                              Row(
                                children: [
                                  Expanded(
                                    child: UIText(
                                      title: context.used(entity.numOfUsed),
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
                                    title: entity.rating.toString(),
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
                                title: context.vnd(entity.price),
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
