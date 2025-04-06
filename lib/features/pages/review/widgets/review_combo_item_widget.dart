import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/carts/ui_cart_combo_service_item.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

class ReviewComboItemWidget extends StatelessWidget {
  final OrderEntity entity;

  const ReviewComboItemWidget({
    super.key,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r16),
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UiCartComboServiceItem(
            entity: entity.combo!,
            cartItem: entity.comboPackage,
          ),
          SizedBox(height: UISizes.height.h12),
          UIText(
            title: "Trải nghiệm của bạn ",
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp16,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h4),
          Row(
            children: List.generate(
              5,
              (index) {
                return SvgPicture.asset(
                  UISvgs.starSvg,
                  height: UISizes.square.r24,
                  width: UISizes.square.r24,
                );
              },
            ).toList(),
          ),
          SizedBox(height: UISizes.height.h12),
          UIText(
            title: "Nhận xét",
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.title,
          ),
          SizedBox(height: UISizes.height.h8),
          UITextArea(),
        ],
      ),
    );
  }
}
