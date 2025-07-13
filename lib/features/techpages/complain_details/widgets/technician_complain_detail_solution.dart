import 'package:flutter/material.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_colors.dart';

class TechnicianComplainDetailSolution extends StatelessWidget {
  final String solution;
  const TechnicianComplainDetailSolution({Key? key, required this.solution})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        UIText(
          title: 'Phương án xử lý',
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
          titleColor: UIColors.text,
        ),
        SizedBox(height: UISizes.height.h8),
        UIText(
          title: solution,
          titleSize: UISizes.font.sp14,
          titleColor: UIColors.text,
        ),
      ],
    );
  }
}
