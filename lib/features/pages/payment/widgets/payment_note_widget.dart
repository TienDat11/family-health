import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class PaymentNoteWidget extends StatelessWidget {
  const PaymentNoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r16),
      color: UIColors.white,
      child: Row(
        children: [
          UIText(
            title: context.note,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primaryColor,
          ),
          SizedBox(width: UISizes.width.w4),
          const Spacer(),
          UIText(
            title: context.notAvailable,
            titleSize: UISizes.font.sp14,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.hint,
          ),
          SizedBox(width: UISizes.width.w4),
          SvgPicture.asset(
            UISvgs.arrowRightSvg,
            colorFilter: ColorFilter.mode(
              UIColors.text,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }
}
