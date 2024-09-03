import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/packages/ui_promotion_item.dart';

class HomePromotionList extends StatelessWidget {
  const HomePromotionList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: _buildTitle(context),
        ),
        SizedBox(height: UISizes.height.h12),
        SizedBox(
          height: UISizes.height.h236,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
            shrinkWrap: true,
            itemBuilder: (_, __) {
              return const UIPromotionItem();
            },
            separatorBuilder: (_, __) {
              return SizedBox(width: UISizes.square.r12);
            },
            itemCount: 5,
          ),
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UIText(
          title: "Khuyến mãi/Chương trình ưu đãi",
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        UIText(
          title: context.viewAll,
          titleSize: UISizes.font.sp12,
          fontWeight: FontWeight.w500,
          titleColor: UIColors.primary,
        ),
      ],
    );
  }
}
