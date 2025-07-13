import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ComplainDetailOrderInfo extends StatelessWidget {
  final ComplainDetailEntity complain;
  const ComplainDetailOrderInfo({super.key, required this.complain});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        UIText(
          title: 'Phương thức trả hàng',
          titleSize: UISizes.font.sp13,
          titleColor: UIColors.gray600,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: UISizes.height.h8),
        UIText(
          title: complain.plan ?? '---',
          titleSize: UISizes.font.sp14,
          titleColor: UIColors.text,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}
