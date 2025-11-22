import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class UIOrderComboContentItem extends StatelessWidget {
  final OrderEntity entity;

  const UIOrderComboContentItem({
    super.key,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    final serviceName =
        entity.combo?.service?.title ?? entity.service?.title ?? '';
    final comboTitle = entity.combo?.title ?? entity.title;

    final fullTitle =
        serviceName.isNotEmpty ? '$serviceName – $comboTitle' : comboTitle;

    final raw = entity.serviceOption?.title;
    final int? usageTime = raw == null ? null : int.tryParse(raw.trim());
    final totalUses = entity.totalUses();
    final giveMore = entity.giveMore ?? 0;
    final originalUses = entity.numberUsage ?? 0;

    return Container(
      color: UIColors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BorderImage.network(
            url: entity.combo?.thumbnail ?? entity.service?.thumbnail,
            widthImage: UISizes.width.w120,
            heightImage: UISizes.height.h84,
            borderRadius: UISizes.square.r8,
          ),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: '$fullTitle x $totalUses lần',
                  titleColor: UIColors.title,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w600,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: UISizes.height.h6),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: UISizes.square.r6,
                  runSpacing: 0,
                  children: [
                    UIRichText(
                      title: '${usageTime}p x $originalUses lần sử dụng',
                      titleColor: UIColors.text,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w400,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (giveMore > 0)
                      UIRichText(
                        title: '+ $giveMore',
                        titleColor: UIColors.primary,
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w600,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: UISizes.height.h8),
                  child: UIText(
                    title: context.vnd(
                      MoneyUtils.getServiceMoney(
                        price: entity.total,
                        discount: 0,
                      ),
                    ),
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp13,
                    fontWeight: FontWeight.w700,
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
