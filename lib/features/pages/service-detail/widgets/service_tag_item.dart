import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

enum TagEnum {
  hot,
  sale,
  empty,
}

class ServiceTagItem extends StatelessWidget {
  final TagEnum tag;

  const ServiceTagItem.hot({super.key, this.tag = TagEnum.hot});
  const ServiceTagItem.sale({super.key, this.tag = TagEnum.sale});
  const ServiceTagItem.empty({super.key, this.tag = TagEnum.empty});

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
