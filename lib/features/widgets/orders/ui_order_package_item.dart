import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';

class UIOrderPackageItem extends StatelessWidget {
  final CartItemEntity entity;

  const UIOrderPackageItem({
    super.key,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BorderImage.network(
          url: entity.thumbnail,
          widthImage: UISizes.square.r100,
          heightImage: UISizes.square.r100,
          borderRadius: UISizes.square.r8,
        ),
        SizedBox(width: UISizes.square.r12),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIText(
                  title: entity.title.toUpperCase(),
                  maxLines: 2,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: UISizes.height.h12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        UIText(
                          title: entity.option?.title ?? Constants.kEmpty,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(
                          title: "x${entity.numOfOption}",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(
                          title: context.vnd(MoneyUtils.getServiceMoney(
                            price: entity.option?.price ?? Constants.zero,
                            discount: entity.option?.discount ?? Constants.zero,
                          )),
                          titleColor: UIColors.primaryColor,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.square.r8),
                    UIText(
                      title: "08h30 - 09h30 25/07/2024",
                      titleColor: UIColors.title,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: UISizes.square.r8),
                    Row(
                      children: [
                        BorderImage.network(
                          url: entity.technician?.thumbnail,
                          widthImage: UISizes.square.r16,
                          heightImage: UISizes.square.r16,
                          borderRadius: UISizes.square.r2,
                        ),
                        SizedBox(width: UISizes.width.w8),
                        UIText(
                          title: entity.technician?.name ?? Constants.kEmpty,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
