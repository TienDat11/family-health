import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class UiCartComboServiceItem extends StatelessWidget {
  final CartEntity entity;
  final CartItemEntity? cartItem;
  final VoidCallback? onEditPressed;

  const UiCartComboServiceItem({
    super.key,
    required this.entity,
    this.cartItem,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BorderImage.network(
          borderRadius: UISizes.square.r8,
          heightImage: UISizes.height.h84,
          widthImage: UISizes.width.w100,
          url: entity.thumbnail,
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
                  title:
                      "${cartItem?.title.toUpperCase()}\n${cartItem?.numberUse} ${(cartItem?.giveMore != null && cartItem?.giveMore != 0) ? '+ ${cartItem?.giveMore}' : ''} lần sử dụng",
                  maxLines: 2,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: UISizes.square.r12),
                Row(
                  children: [
                    UIText(
                      title: "${entity.usageTime}p/lần",
                      titleColor: UIColors.title,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: UISizes.square.r8),
                    UIText(
                      title: "Áp dụng cho gói Normal",
                      titleColor: UIColors.title,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r12),
                UIText(
                  title: context.vnd(MoneyUtils.getServiceMoney(
                    price: cartItem?.price ?? 0,
                    discount: cartItem?.discount ?? 0,
                  )),
                  titleColor: UIColors.primaryColor,
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
