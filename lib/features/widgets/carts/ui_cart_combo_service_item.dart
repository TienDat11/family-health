import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class UiCartComboServiceItem extends StatelessWidget {
  final CartEntity entity;
  final CartItemEntity? cartItem;

  const UiCartComboServiceItem({
    super.key,
    required this.entity,
    this.cartItem,
  });

  @override
  Widget build(BuildContext context) {
    PackageComboEntity? packageCombo;
    if (cartItem is PackageComboEntity) {
      packageCombo = cartItem as PackageComboEntity;
    }

    final service = packageCombo?.service;
    final option = packageCombo?.serviceOption;

    final String serviceName = service?.title ?? cartItem?.title ?? '';
    final String optionName = option?.title ?? '';
    final String packageName = packageCombo?.title ?? '';

    final String titleLine1 = (serviceName.isNotEmpty &&
            optionName.isNotEmpty &&
            packageName.isNotEmpty)
        ? '$packageName - $serviceName x ${optionName.withMinutesSuffix()}'
        : serviceName;

    final String titleLine2 =
        "${cartItem?.numberUse} ${(cartItem?.giveMore != null && cartItem?.giveMore != 0) ? '+ ${cartItem?.giveMore}' : ''} lần sử dụng";

    final String fullTitle = '$titleLine1\n$titleLine2';
    final int usageTimeDisplay = int.tryParse(optionName) ?? entity.usageTime;
    return Row(
      children: [
        BorderImage.network(
          borderRadius: UISizes.square.r8,
          heightImage: UISizes.height.h84,
          widthImage: UISizes.width.w100,
          url: service?.thumbnail ?? entity.thumbnail,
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
                  title: fullTitle,
                  maxLines: 4,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: UISizes.height.h4),
                UIText(
                  title: context.usageTime(usageTimeDisplay),
                  titleColor: UIColors.title,
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: UISizes.height.h8),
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
